# Release Notes - IntyBASIC Development Environment v1.0.0

**Release Date:** 2025-11-19

## 🎉 Initial Release

This is the first release of the IntyBASIC Test Project, providing a complete development environment for Intellivision game development using IntyBASIC.

## 🌟 Highlights

- **One-Command Setup** - Automated installation for all platforms
- **Cross-Platform Support** - Works on Linux, Mac, Windows, and Docker
- **Complete Toolchain** - Compiler, assembler, and emulator included
- **Comprehensive Docs** - Everything you need to get started
- **Production Ready** - Tested and working out of the box

## 📦 What's Included

### Development Tools

| Tool | Version | Purpose |
|------|---------|---------|
| **IntyBASIC** | v1.5.1 | BASIC to assembly compiler |
| **as1600** | Latest | CP1610 assembler |
| **jzintv** | Latest | Intellivision emulator |

### Documentation

- **README.md** - Project overview and quick start
- **SETUP.md** - Complete installation guide (all platforms)
- **SETUP_WINDOWS.md** - Windows-specific setup guide
- **INTYBASIC_REFERENCE.md** - Complete language reference (640+ lines)
- **CLAUDE.md** - AI assistant context and guidelines

### Automation

- **setup.sh** - Automated installation script (Linux/Mac/WSL2)
  - Auto-detects OS and package manager
  - Downloads and compiles tools from source
  - Creates helper scripts
  - Verifies installation

- **Dockerfile** - Containerized development environment
- **docker-compose.yml** - Easy container management

### Examples

- **hello.bas** - Working "Hello World" program for Intellivision

### Helper Scripts

Created automatically by setup.sh:
- **intybuild** - Compile and assemble in one command
- **intyrun** - Build and run in emulator

## 🚀 Getting Started

### Quick Start (Linux/Mac/WSL2)

```bash
git clone https://github.com/YOUR-USERNAME/intvbasic-test.git
cd intvbasic-test
./setup.sh
export PATH="$(pwd)/bin:$PATH"
intybuild examples/hello.bas
```

### Quick Start (Docker)

```bash
git clone https://github.com/YOUR-USERNAME/intvbasic-test.git
cd intvbasic-test
docker-compose build
docker-compose run intybasic
intybuild examples/hello.bas
```

### Quick Start (Windows)

See [SETUP_WINDOWS.md](SETUP_WINDOWS.md) for detailed Windows setup instructions covering:
- WSL2 (recommended)
- Native Windows with pre-built binaries
- MSYS2 compilation
- Docker Desktop

## 🎯 Platform Support

| Platform | Method | Status |
|----------|--------|--------|
| Ubuntu/Debian | `./setup.sh` | ✅ Tested |
| Fedora/RHEL | `./setup.sh` | ✅ Supported |
| macOS | `./setup.sh` | ✅ Documented |
| Windows WSL2 | `./setup.sh` | ✅ Recommended |
| Windows Native | Pre-built | ✅ Documented |
| Windows MSYS2 | Source build | ✅ Documented |
| Docker (Any OS) | `docker-compose` | ✅ Tested |

## 📖 Documentation Highlights

### Language Reference

The included **INTYBASIC_REFERENCE.md** covers:
- All commands and syntax
- Variable types (8-bit and 16-bit)
- Control flow statements
- Graphics, sprites, and display
- Sound and music
- Input handling
- Best practices and gotchas

### Setup Guides

Comprehensive setup instructions for:
- Automated installation
- Manual installation
- Dependency installation
- ROM file setup
- Troubleshooting
- Development workflow

## 💡 Usage Examples

### Basic Workflow

```bash
# Write your program
nano my_game.bas

# Build it
intybuild my_game.bas

# Run it
jzintv my_game.bin
```

### Example Program

```basic
' Simple Intellivision program
DIM x, y

main:
    x = 80
    y = 50
    CLS

game_loop:
    IF CONT1.UP THEN y = y - 1
    IF CONT1.DOWN THEN y = y + 1
    IF CONT1.LEFT THEN x = x - 1
    IF CONT1.RIGHT THEN x = x + 1

    SPRITE 0, x, y, 0
    WAIT
    GOTO game_loop
```

## 🔧 System Requirements

### Minimum Requirements

- **Disk Space**: 50MB for tools, 100MB recommended
- **RAM**: 512MB minimum
- **OS**: Any modern Linux, macOS 10.12+, Windows 10+

### Required Software (Auto-installed)

- C/C++ compiler (gcc/clang)
- Make
- Git
- SDL 1.2 development libraries (for emulator)
- Bison and Flex (for assembler)

## 📝 Known Issues

1. **ROM Files Required** - Emulator needs `exec.bin` and `grom.bin` (not included, see docs)
2. **Network Required** - Initial setup downloads source code from GitHub
3. **Build Time** - First-time compilation takes 2-5 minutes depending on system

## 🔮 Future Plans

Potential future enhancements:
- Additional example programs (Pong, Space Invaders, etc.)
- CI/CD pipeline for automated testing
- Pre-built Docker images on Docker Hub
- VSCode extension for syntax highlighting
- IntyColor integration for graphics conversion
- More advanced tutorials

## 🙏 Acknowledgments

- **Oscar Toledo Gutiérrez (nanochess)** - Creator of IntyBASIC
- **Joe Zbiciak (intvnut)** - Creator of jzintv and SDK-1600
- **Intellivision Community** - Ongoing support and development

## 📄 License

This project is licensed under the MIT License.

IntyBASIC compiler is © 2014-2025 Oscar Toledo Gutiérrez.

## 🔗 Resources

- **IntyBASIC Official**: https://nanochess.org/intybasic.html
- **IntyBASIC GitHub**: https://github.com/nanochess/IntyBASIC
- **jzintv Official**: http://spatula-city.org/~im14u2c/intv/
- **AtariAge Forums**: https://forums.atariage.com/forum/145-intellivision-programming/
- **Intellivision Revolution**: https://intellivisionrevolution.com/intybasic

## 📬 Support

- **Issues**: Open an issue on GitHub
- **Community**: Join the AtariAge Intellivision Programming forum
- **Documentation**: See SETUP.md and INTYBASIC_REFERENCE.md

---

**Start creating retro games today!** 🎮👾

This release makes Intellivision game development accessible to everyone, regardless of platform or experience level.
