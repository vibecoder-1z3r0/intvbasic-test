#!/bin/bash
#
# IntyBASIC Development Environment Setup Script
# Automatically downloads, compiles, and installs IntyBASIC toolchain
#
# Usage: ./setup.sh [--system-install]
#
# By default, tools are installed to ./bin (local to project)
# Use --system-install to install to /usr/local/bin (requires sudo)
#

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
SYSTEM_INSTALL=false
if [[ "$1" == "--system-install" ]]; then
    SYSTEM_INSTALL=true
    INSTALL_DIR="/usr/local/bin"
else
    INSTALL_DIR="$(pwd)/bin"
fi

TOOLS_DIR="$(pwd)/tools"
BUILD_DIR="$(pwd)/build"

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Detect OS
detect_os() {
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        OS="linux"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        OS="macos"
    else
        OS="unknown"
    fi
    log_info "Detected OS: $OS"
}

# Install dependencies
install_dependencies() {
    log_info "Installing dependencies..."

    if [[ "$OS" == "linux" ]]; then
        if command_exists apt-get; then
            log_info "Using apt-get package manager"
            sudo apt-get update
            sudo apt-get install -y build-essential git wget unzip \
                libsdl1.2-dev bison flex readline-common || {
                log_warning "Some packages failed to install. Continuing anyway..."
            }
        elif command_exists yum; then
            log_info "Using yum package manager"
            sudo yum groupinstall -y "Development Tools"
            sudo yum install -y git wget unzip SDL-devel bison flex readline-devel
        else
            log_warning "Unknown package manager. Please install: gcc, make, git, wget, libsdl1.2-dev, bison, flex"
            read -p "Continue anyway? (y/n) " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                exit 1
            fi
        fi
    elif [[ "$OS" == "macos" ]]; then
        if ! command_exists brew; then
            log_error "Homebrew not found. Please install from https://brew.sh"
            exit 1
        fi
        log_info "Using Homebrew package manager"
        brew install git wget sdl12-compat bison
    fi

    log_success "Dependencies installed"
}

# Create directories
create_directories() {
    log_info "Creating directories..."
    mkdir -p "$TOOLS_DIR"
    mkdir -p "$BUILD_DIR"
    mkdir -p "$INSTALL_DIR"
    log_success "Directories created"
}

# Build IntyBASIC
build_intybasic() {
    log_info "Building IntyBASIC compiler..."

    cd "$TOOLS_DIR"

    if [[ ! -d "IntyBASIC" ]]; then
        log_info "Cloning IntyBASIC repository..."
        git clone https://github.com/nanochess/IntyBASIC.git
    else
        log_info "IntyBASIC repository already exists, pulling latest..."
        cd IntyBASIC
        git pull
        cd ..
    fi

    cd IntyBASIC

    log_info "Compiling IntyBASIC..."
    make clean 2>/dev/null || true
    make

    if [[ ! -f "intybasic" ]]; then
        log_error "IntyBASIC compilation failed!"
        exit 1
    fi

    # Install
    if [[ "$SYSTEM_INSTALL" == true ]]; then
        sudo cp intybasic "$INSTALL_DIR/"
        sudo cp intybasic_prologue.asm "$INSTALL_DIR/"
        sudo cp intybasic_epilogue.asm "$INSTALL_DIR/"
    else
        cp intybasic "$INSTALL_DIR/"
        cp intybasic_prologue.asm "$INSTALL_DIR/"
        cp intybasic_epilogue.asm "$INSTALL_DIR/"
    fi

    log_success "IntyBASIC compiled and installed to $INSTALL_DIR/intybasic"

    cd ../..
}

# Build jzintv (includes as1600)
build_jzintv() {
    log_info "Building jzintv and SDK-1600 tools..."

    cd "$TOOLS_DIR"

    if [[ ! -d "jzintv" ]]; then
        log_info "Cloning jzintv repository..."
        git clone https://github.com/lutris/jzintv.git
    else
        log_info "jzintv repository already exists, pulling latest..."
        cd jzintv
        git pull
        cd ..
    fi

    cd jzintv

    # Create bin directory
    mkdir -p bin

    log_info "Compiling jzintv..."

    if [[ "$OS" == "linux" ]]; then
        make -f Makefile.linux || {
            log_warning "jzintv compilation failed. Trying to build just as1600..."
        }
    elif [[ "$OS" == "macos" ]]; then
        make -f Makefile.osx_unix || {
            log_warning "jzintv compilation failed. Trying to build just as1600..."
        }
    fi

    # Build as1600 separately if needed
    if [[ ! -f "bin/as1600" ]]; then
        log_info "Building as1600 assembler separately..."
        cd asm

        # Create symlink if needed
        if [[ ! -f "as1600.y" ]]; then
            ln -s as1600_real.y as1600.y
        fi

        # Try to build
        make || {
            log_error "as1600 compilation failed!"
            cd ../..
            return 1
        }

        cd ..
    fi

    # Install binaries
    BINARIES=("as1600" "jzintv" "bin2rom" "rom2bin")

    for binary in "${BINARIES[@]}"; do
        if [[ -f "bin/$binary" ]]; then
            if [[ "$SYSTEM_INSTALL" == true ]]; then
                sudo cp "bin/$binary" "$INSTALL_DIR/"
            else
                cp "bin/$binary" "$INSTALL_DIR/"
            fi
            log_success "$binary installed to $INSTALL_DIR/$binary"
        else
            log_warning "$binary not found, skipping"
        fi
    done

    cd ../..
}

# Download helper scripts
create_helper_scripts() {
    log_info "Creating helper scripts..."

    # Create compile script
    cat > "$INSTALL_DIR/intybuild" << 'EOF'
#!/bin/bash
# IntyBASIC build helper script
# Usage: intybuild source.bas [output_name]

if [[ $# -lt 1 ]]; then
    echo "Usage: intybuild source.bas [output_name]"
    exit 1
fi

SOURCE="$1"
BASENAME="${2:-$(basename "$SOURCE" .bas)}"

echo "Compiling $SOURCE to ${BASENAME}.asm..."
intybasic "$SOURCE" "${BASENAME}.asm" || exit 1

echo "Assembling ${BASENAME}.asm to ${BASENAME}.bin..."
as1600 -o "${BASENAME}.bin" -l "${BASENAME}.lst" "${BASENAME}.asm" || exit 1

echo "Build complete: ${BASENAME}.bin"
echo "To run: jzintv ${BASENAME}.bin"
EOF

    chmod +x "$INSTALL_DIR/intybuild"
    log_success "Created helper script: intybuild"

    # Create run script
    cat > "$INSTALL_DIR/intyrun" << 'EOF'
#!/bin/bash
# IntyBASIC run helper script
# Usage: intyrun source.bas

if [[ $# -lt 1 ]]; then
    echo "Usage: intyrun source.bas"
    exit 1
fi

SOURCE="$1"
BASENAME="$(basename "$SOURCE" .bas)"

# Build
intybuild "$SOURCE" "$BASENAME" || exit 1

# Find ROM files
ROM_PATHS=(
    "$HOME/.jzintv"
    "/usr/local/share/jzintv"
    "/usr/share/jzintv"
)

EXEC_ROM=""
GROM_ROM=""

for path in "${ROM_PATHS[@]}"; do
    if [[ -f "$path/exec.bin" ]] && [[ -f "$path/grom.bin" ]]; then
        EXEC_ROM="$path/exec.bin"
        GROM_ROM="$path/grom.bin"
        break
    fi
done

# Run emulator
if [[ -n "$EXEC_ROM" ]]; then
    echo "Running ${BASENAME}.bin in jzintv..."
    jzintv -e "$EXEC_ROM" -g "$GROM_ROM" "${BASENAME}.bin"
else
    echo "Warning: ROM files (exec.bin, grom.bin) not found in standard locations"
    echo "Attempting to run without ROM specification..."
    jzintv "${BASENAME}.bin"
fi
EOF

    chmod +x "$INSTALL_DIR/intyrun"
    log_success "Created helper script: intyrun"
}

# Create ROM directory instructions
setup_rom_directory() {
    log_info "Setting up ROM directory..."

    ROM_DIR="$HOME/.jzintv"
    mkdir -p "$ROM_DIR"

    if [[ ! -f "$ROM_DIR/exec.bin" ]] || [[ ! -f "$ROM_DIR/grom.bin" ]]; then
        log_warning "ROM files (exec.bin, grom.bin) not found in $ROM_DIR"
        log_info "You'll need to obtain these files to run the emulator"
        log_info "Place them in: $ROM_DIR/"
        log_info "See SETUP.md for more information on obtaining ROM files"
    else
        log_success "ROM files found in $ROM_DIR"
    fi
}

# Verify installation
verify_installation() {
    log_info "Verifying installation..."

    # Add bin to PATH for this session if local install
    if [[ "$SYSTEM_INSTALL" == false ]]; then
        export PATH="$INSTALL_DIR:$PATH"
    fi

    TOOLS=("intybasic" "as1600")
    ALL_OK=true

    for tool in "${TOOLS[@]}"; do
        if command_exists "$tool"; then
            VERSION=$("$tool" --version 2>&1 | head -1 || "$tool" --help 2>&1 | head -1)
            log_success "$tool is available: $VERSION"
        else
            log_error "$tool not found in PATH!"
            ALL_OK=false
        fi
    done

    # Check jzintv separately
    if command_exists jzintv; then
        log_success "jzintv is available"
    else
        log_warning "jzintv not found (optional, needed only for emulation)"
    fi

    if [[ "$ALL_OK" == true ]]; then
        log_success "Installation verified successfully!"
    else
        log_error "Some tools are missing. Check errors above."
        return 1
    fi
}

# Print completion message
print_completion() {
    echo ""
    echo -e "${GREEN}================================${NC}"
    echo -e "${GREEN}Installation Complete!${NC}"
    echo -e "${GREEN}================================${NC}"
    echo ""

    if [[ "$SYSTEM_INSTALL" == false ]]; then
        echo -e "${YELLOW}Add tools to your PATH:${NC}"
        echo -e "  export PATH=\"$INSTALL_DIR:\$PATH\""
        echo ""
        echo -e "${YELLOW}Or add to your ~/.bashrc or ~/.zshrc:${NC}"
        echo -e "  echo 'export PATH=\"$INSTALL_DIR:\$PATH\"' >> ~/.bashrc"
        echo ""
    fi

    echo -e "${BLUE}Quick Start:${NC}"
    echo -e "  1. Write a program: ${GREEN}nano examples/test.bas${NC}"
    echo -e "  2. Build it: ${GREEN}intybuild examples/test.bas${NC}"
    echo -e "  3. Run it: ${GREEN}intyrun examples/test.bas${NC}"
    echo ""
    echo -e "${BLUE}Manual workflow:${NC}"
    echo -e "  ${GREEN}intybasic source.bas output.asm${NC}"
    echo -e "  ${GREEN}as1600 -o game.bin output.asm${NC}"
    echo -e "  ${GREEN}jzintv game.bin${NC}"
    echo ""
    echo -e "${BLUE}See SETUP.md for full documentation${NC}"
    echo ""
}

# Main installation flow
main() {
    echo -e "${BLUE}"
    echo "========================================"
    echo "IntyBASIC Development Environment Setup"
    echo "========================================"
    echo -e "${NC}"

    detect_os

    log_info "Installation directory: $INSTALL_DIR"

    if [[ "$SYSTEM_INSTALL" == true ]]; then
        log_warning "System install requires sudo privileges"
    fi

    echo ""
    read -p "Continue with installation? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        log_info "Installation cancelled"
        exit 0
    fi

    create_directories
    install_dependencies
    build_intybasic
    build_jzintv
    create_helper_scripts
    setup_rom_directory
    verify_installation
    print_completion
}

# Run main
main "$@"
