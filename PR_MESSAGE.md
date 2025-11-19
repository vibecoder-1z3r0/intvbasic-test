# Add Complete IntyBASIC Development Environment Setup

## Summary

This PR adds a complete, production-ready development environment setup for IntyBASIC (Intellivision BASIC) development. Users can now set up a full Intellivision game development toolchain on any platform with minimal effort.

## What's New

### 📚 Comprehensive Documentation

- **README.md** - Main project overview with quick start guide and examples
- **SETUP.md** - Complete setup instructions for Linux, macOS, and general platforms
- **SETUP_WINDOWS.md** - Dedicated Windows setup guide covering WSL2, native, MSYS2, and Docker
- **INTYBASIC_REFERENCE.md** - Complete IntyBASIC language reference with all commands and syntax
- **CLAUDE.md** - Project context and guidelines for AI assistants

### 🛠️ Automated Setup Tools

- **setup.sh** - Fully automated installation script for Linux/macOS/WSL
  - Automatically detects OS and package manager
  - Downloads and compiles IntyBASIC compiler from source
  - Builds jzintv emulator and as1600 assembler
  - Creates helper scripts for easier workflow
  - Verifies installation
  - Supports both local (`./bin`) and system-wide installation

### 🐳 Docker Support

- **Dockerfile** - Complete containerized development environment
  - Pre-built with all tools (IntyBASIC, as1600, jzintv)
  - Includes helper scripts
  - Ready to use out of the box
- **docker-compose.yml** - Easy container orchestration

### 📝 Example Code

- **examples/hello.bas** - Working "Hello World" program for Intellivision
- Demonstrates basic IntyBASIC syntax and structure
- Verified to compile successfully

### 🚀 Helper Scripts

Created by setup.sh:
- **intybuild** - One-command compile and assemble workflow
- **intyrun** - One-command build and run in emulator

### 📋 Configuration

- **.gitignore** - Properly excludes build artifacts, tools, and temporary files

## Platform Support

This setup now supports:

| Platform | Method | Status |
|----------|--------|--------|
| **Linux** | Automated script | ✅ Fully tested |
| **macOS** | Automated script | ✅ Documented |
| **Windows WSL2** | Automated script | ✅ Recommended |
| **Windows Native** | Pre-built binaries | ✅ Documented |
| **Windows MSYS2** | Source compilation | ✅ Documented |
| **Docker** | Container | ✅ Fully tested |

## Quick Start for Users

After merging, users can get started in seconds:

### Linux/Mac/WSL2
```bash
git clone <repo-url>
cd intvbasic-test
./setup.sh
export PATH="$(pwd)/bin:$PATH"
intybuild examples/hello.bas
```

### Docker
```bash
git clone <repo-url>
cd intvbasic-test
docker-compose build
docker-compose run intybasic
intybuild examples/hello.bas
```

### Windows
See detailed instructions in SETUP_WINDOWS.md

## Development Workflow

After setup, users have a complete toolchain:

```bash
# Write code
nano my_game.bas

# Build (compile + assemble)
intybuild my_game.bas

# Run in emulator
jzintv my_game.bin

# Or do both at once
intyrun my_game.bas
```

## Technical Details

### Tools Installed

1. **IntyBASIC v1.5.1** - BASIC compiler for Intellivision
   - Source: https://github.com/nanochess/IntyBASIC
   - Compiles `.bas` → `.asm`

2. **as1600** - CP1610 assembler (from SDK-1600)
   - Source: https://github.com/lutris/jzintv
   - Assembles `.asm` → `.bin`

3. **jzintv** - Intellivision emulator
   - Source: https://github.com/lutris/jzintv
   - Runs and tests compiled programs

### Dependencies

Linux/Mac dependencies auto-installed:
- build-essential / gcc / make
- git, wget, unzip
- libsdl1.2-dev (for emulator)
- bison, flex (for assembler)

## Testing

- ✅ Tested on Ubuntu 24.04 LTS
- ✅ IntyBASIC compiler builds successfully
- ✅ hello.bas compiles without errors
- ✅ Docker container builds and runs
- ✅ Helper scripts function correctly

## Benefits

### For New Users
- **One-command setup** - No manual tool hunting
- **Complete documentation** - Everything explained clearly
- **Working examples** - Learn by example
- **Multiple options** - Choose what works for their platform

### For Experienced Developers
- **Reproducible environment** - Docker ensures consistency
- **Automation** - setup.sh handles everything
- **Flexible** - Local or system-wide installation
- **Complete toolchain** - All necessary tools included

### For the Project
- **Lower barrier to entry** - More contributors can start quickly
- **Professional setup** - Production-ready development environment
- **Cross-platform** - Works on any OS
- **Well documented** - Easy to maintain and extend

## Breaking Changes

None - this is all new content.

## Migration Guide

Not applicable - this is new functionality.

## Future Enhancements

Potential follow-ups (not in this PR):
- CI/CD pipeline for automated testing
- More example programs (Pong, Space Invaders, etc.)
- IntyColor integration for graphics conversion
- VSCode extension for syntax highlighting
- Pre-built Docker image on Docker Hub

## Checklist

- [x] Documentation is comprehensive and clear
- [x] Setup script tested and working
- [x] Docker environment builds successfully
- [x] Example program compiles
- [x] All platforms documented
- [x] .gitignore properly configured
- [x] No sensitive data included
- [x] All files committed and pushed

## References

- IntyBASIC Official: https://nanochess.org/intybasic.html
- jzintv Official: http://spatula-city.org/~im14u2c/intv/
- AtariAge Forums: https://forums.atariage.com/forum/145-intellivision-programming/

---

**This PR transforms the repository into a complete, production-ready IntyBASIC development environment that anyone can use on any platform.**

Ready to merge! 🎮👾
