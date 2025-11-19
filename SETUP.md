# IntyBASIC Development Environment Setup

This guide will help you set up a complete IntyBASIC development environment with all necessary tools.

## What You'll Get

A complete toolchain for Intellivision development:
1. **IntyBASIC** - BASIC compiler for Intellivision
2. **as1600** - Assembler (from SDK-1600)
3. **jzintv** - Intellivision emulator
4. **ROM files** - EXEC and GROM files needed for emulation

## Quick Start (Linux/Mac)

```bash
cd intvbasic-test
chmod +x setup.sh
./setup.sh
```

This will automatically download, compile, and install all tools.

---

## Manual Setup by Platform

### Linux (Ubuntu/Debian)

#### 1. Install Dependencies

```bash
sudo apt-get update
sudo apt-get install -y build-essential git wget unzip \
    libsdl1.2-dev bison flex readline-common
```

#### 2. Clone This Repository

```bash
git clone https://github.com/YOUR-USERNAME/intvbasic-test.git
cd intvbasic-test
mkdir -p tools bin
```

#### 3. Build IntyBASIC Compiler

```bash
cd tools
git clone https://github.com/nanochess/IntyBASIC.git
cd IntyBASIC
make
sudo cp intybasic /usr/local/bin/
# Or just use: export PATH=$PATH:$(pwd)
cd ../..
```

#### 4. Build jzintv (includes as1600)

```bash
cd tools
git clone https://github.com/lutris/jzintv.git
cd jzintv
make -f Makefile.linux

# Install binaries
sudo cp bin/jzintv /usr/local/bin/
sudo cp bin/as1600 /usr/local/bin/
sudo cp bin/bin2rom /usr/local/bin/

cd ../..
```

#### 5. Get ROM Files (Required for Emulation)

You need the Intellivision EXEC and GROM ROM files. These are copyrighted but available:

**Option A - From Intellivision Lives CD** (legal if you own it):
- Extract `exec.bin` and `grom.bin` from the CD

**Option B - Download from authorized sources**:
- Check https://github.com/jenergy/jzIntvImGui/tree/master/ROMs
- Or search for "intellivision exec.bin grom.bin" (verify source legitimacy)

Place ROM files in:
```bash
mkdir -p ~/.jzintv
cp exec.bin grom.bin ~/.jzintv/
```

#### 6. Verify Installation

```bash
intybasic --version
as1600 --help
jzintv --help
```

---

### macOS

#### 1. Install Homebrew (if not already installed)

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### 2. Install Dependencies

```bash
brew install git wget sdl12-compat bison
```

#### 3. Follow Linux Steps 2-6

The build process is identical to Linux after installing dependencies.

**Note**: On macOS, you may need to use `gmake` instead of `make`.

---

### Windows

#### Option 1: WSL2 (Recommended)

1. Install WSL2 with Ubuntu:
   ```powershell
   wsl --install -d Ubuntu
   ```

2. Open Ubuntu terminal and follow the Linux instructions above

3. Access files from Windows at: `\\wsl$\Ubuntu\home\YOUR-USERNAME\intvbasic-test`

#### Option 2: Native Windows

1. **Download Pre-built Binaries**:
   - IntyBASIC: https://github.com/nanochess/IntyBASIC/releases
   - jzintv: http://spatula-city.org/~im14u2c/intv/

2. **Extract to directories**:
   ```
   C:\intybasic\
   C:\jzintv\
   ```

3. **Add to PATH**:
   - Open System Properties → Environment Variables
   - Edit PATH and add:
     - `C:\intybasic`
     - `C:\jzintv\bin`

4. **Get ROM files** and place in:
   ```
   C:\jzintv\rom\exec.bin
   C:\jzintv\rom\grom.bin
   ```

#### Option 3: MSYS2/MinGW

1. Install MSYS2 from https://www.msys2.org/

2. Open MSYS2 terminal:
   ```bash
   pacman -S git make gcc bison flex mingw-w64-x86_64-SDL
   ```

3. Follow Linux build instructions

---

## Development Workflow

### 1. Write Your Program

```bash
cd examples
nano my_game.bas
```

Example program:
```basic
' Simple game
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

### 2. Compile to Assembly

```bash
intybasic my_game.bas my_game.asm
```

### 3. Assemble to Binary

```bash
as1600 -o my_game.bin -l my_game.lst my_game.asm
```

### 4. Run in Emulator

```bash
jzintv my_game.bin
```

Or with ROM paths:
```bash
jzintv -e ~/.jzintv/exec.bin -g ~/.jzintv/grom.bin my_game.bin
```

---

## Makefile for Easier Builds

Create a `Makefile` in your project:

```makefile
# IntyBASIC Project Makefile

INTYBASIC = intybasic
AS1600 = as1600
JZINTV = jzintv
EXEC = ~/.jzintv/exec.bin
GROM = ~/.jzintv/grom.bin

# Your game name
GAME = my_game

all: $(GAME).bin

$(GAME).asm: $(GAME).bas
	$(INTYBASIC) $< $@

$(GAME).bin: $(GAME).asm
	$(AS1600) -o $@ -l $(GAME).lst $<

run: $(GAME).bin
	$(JZINTV) -e $(EXEC) -g $(GROM) $<

clean:
	rm -f *.asm *.bin *.lst *.cfg

.PHONY: all run clean
```

Then simply use:
```bash
make          # Build
make run      # Build and run
make clean    # Clean up
```

---

## Docker Setup

If you prefer containerized development, see `Dockerfile` in this repository.

```bash
# Build image
docker build -t intybasic-dev .

# Run container
docker run -it --rm \
    -v $(pwd):/workspace \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    intybasic-dev
```

---

## Troubleshooting

### "SDL.h not found" when building jzintv

**Linux**: `sudo apt-get install libsdl1.2-dev`
**Mac**: `brew install sdl12-compat`

### "exec.bin not found" when running jzintv

Place ROM files in `~/.jzintv/` or specify with `-e` and `-g` flags:
```bash
jzintv -e /path/to/exec.bin -g /path/to/grom.bin game.bin
```

### Permission denied on scripts

```bash
chmod +x setup.sh
```

### as1600 not found after building jzintv

Make sure you built with the correct Makefile:
```bash
make -f Makefile.linux
```

Check if binary exists:
```bash
ls -la tools/jzintv/bin/
```

---

## Additional Tools (Optional)

### IntyColor - Graphics Converter

Converts PNG/BMP images to IntyBASIC data:

```bash
cd tools
git clone https://github.com/nanochess/IntyColor.git
cd IntyColor
make
sudo cp intycolor /usr/local/bin/
```

Usage:
```bash
intycolor image.png output.bas
```

### jzIntvImGui - GUI Frontend

A modern GUI for jzintv:

```bash
git clone https://github.com/jenergy/jzIntvImGui.git
cd jzIntvImGui
# Follow build instructions in repo
```

---

## Resources

- **IntyBASIC Manual**: `tools/IntyBASIC/manual.txt`
- **This Project's Reference**: `INTYBASIC_REFERENCE.md`
- **Community Forums**: https://forums.atariage.com/forum/145-intellivision-programming/
- **Official Site**: https://nanochess.org/intybasic.html

---

## Quick Reference Card

```
Compile:    intybasic source.bas output.asm
Assemble:   as1600 -o game.bin game.asm
Run:        jzintv game.bin
Build All:  intybasic src.bas out.asm && as1600 -o game.bin out.asm && jzintv game.bin
```

---

**Last Updated**: 2025-11-19
