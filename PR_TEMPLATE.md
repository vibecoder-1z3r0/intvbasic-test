## PR Title
```
Add complete development environment setup with automated installation
```

## PR Description

### 🎯 Overview
Adds a complete, cross-platform IntyBASIC development environment with one-command setup for Linux, macOS, Windows, and Docker.

### ✨ What's New

**📚 Documentation**
- Complete setup guides for all platforms (Linux, Mac, Windows, Docker)
- Comprehensive IntyBASIC language reference
- Quick start guide with working examples

**🤖 Automated Installation**
- `setup.sh` - One-command setup for Linux/Mac/WSL2
- Automatically downloads and compiles all tools
- Creates helper scripts (`intybuild`, `intyrun`)

**🐳 Docker Support**
- Complete containerized development environment
- Pre-configured with all tools
- Works on any platform

**📝 Examples**
- Working "Hello World" program
- Verified compilation

### 🚀 Quick Start

**Linux/Mac/WSL2:**
```bash
./setup.sh
export PATH="$(pwd)/bin:$PATH"
intybuild examples/hello.bas
```

**Docker:**
```bash
docker-compose build
docker-compose run intybasic
```

### 🛠️ Tools Included

- **IntyBASIC v1.5.1** - BASIC compiler for Intellivision
- **as1600** - CP1610 assembler
- **jzintv** - Intellivision emulator

### ✅ Testing

- [x] Tested on Ubuntu 24.04 LTS
- [x] IntyBASIC compiles successfully
- [x] Example program works
- [x] Docker builds and runs
- [x] All documentation reviewed

### 📊 Impact

**Before:** Manual tool installation, unclear setup process
**After:** One-command setup on any platform

### 🎮 Try It

```bash
git checkout claude/learn-intvbasic-01CtMYcvUerdR1XPSjSFZc6u
./setup.sh
intybuild examples/hello.bas
```

---

**Ready to merge!** This makes IntyBASIC development accessible to everyone. 🎮👾
