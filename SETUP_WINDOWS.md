# IntyBASIC Setup for Windows

Complete guide for setting up IntyBASIC development environment on Windows.

## Option 1: WSL2 (Recommended) ⭐

Windows Subsystem for Linux provides a native Linux environment.

### Step 1: Install WSL2

Open PowerShell as Administrator:

```powershell
wsl --install -d Ubuntu
```

Restart your computer when prompted.

### Step 2: Set up Ubuntu

1. Launch "Ubuntu" from Start Menu
2. Create a username and password
3. Update packages:
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

### Step 3: Clone Repository

```bash
cd ~
git clone https://github.com/YOUR-USERNAME/intvbasic-test.git
cd intvbasic-test
```

### Step 4: Run Setup Script

```bash
chmod +x setup.sh
./setup.sh
```

### Step 5: Add to PATH

```bash
echo 'export PATH="$HOME/intvbasic-test/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### Step 6: Access from Windows

Your Linux files are accessible from Windows at:
```
\\wsl$\Ubuntu\home\YOUR-USERNAME\intybasic-test
```

You can edit files with any Windows editor and build in WSL terminal!

### Using VS Code with WSL

1. Install VS Code on Windows
2. Install "WSL" extension
3. Click green icon in bottom-left → "Connect to WSL"
4. Open your project folder

---

## Option 2: Native Windows (Pre-built Binaries)

### Step 1: Download Tools

1. **IntyBASIC**:
   - Visit: https://github.com/nanochess/IntyBASIC/releases
   - Download latest `intybasic_compiler_vX.X.X.zip`
   - Extract to `C:\intybasic\`

2. **jzintv & SDK-1600**:
   - Visit: http://spatula-city.org/~im14u2c/intv/
   - Download latest Windows build
   - Extract to `C:\jzintv\`

### Step 2: Add to PATH

1. Open Start Menu, search "Environment Variables"
2. Click "Edit the system environment variables"
3. Click "Environment Variables..." button
4. Under "User variables", select "Path" and click "Edit"
5. Click "New" and add:
   - `C:\intybasic`
   - `C:\jzintv\bin`
6. Click OK on all dialogs

### Step 3: Verify Installation

Open Command Prompt (cmd) or PowerShell:

```cmd
intybasic --version
as1600 --help
jzintv --help
```

### Step 4: Get ROM Files

1. Obtain `exec.bin` and `grom.bin` (see main SETUP.md)
2. Create directory: `C:\jzintv\rom\`
3. Place ROM files there

### Step 5: Create Batch Scripts

Create `C:\intybasic\intybuild.bat`:

```batch
@echo off
REM IntyBASIC build script for Windows
REM Usage: intybuild source.bas [output_name]

if "%1"=="" (
    echo Usage: intybuild source.bas [output_name]
    exit /b 1
)

set SOURCE=%1
set BASENAME=%~n1
if not "%2"=="" set BASENAME=%2

echo Compiling %SOURCE% to %BASENAME%.asm...
intybasic %SOURCE% %BASENAME%.asm C:\intybasic\ || exit /b 1

echo Assembling %BASENAME%.asm to %BASENAME%.bin...
as1600 -o %BASENAME%.bin -l %BASENAME%.lst %BASENAME%.asm || exit /b 1

echo Build complete: %BASENAME%.bin
echo To run: jzintv %BASENAME%.bin
```

Create `C:\intybasic\intyrun.bat`:

```batch
@echo off
REM IntyBASIC run script for Windows
REM Usage: intyrun source.bas

if "%1"=="" (
    echo Usage: intyrun source.bas
    exit /b 1
)

set SOURCE=%1
set BASENAME=%~n1

call intybuild %SOURCE% %BASENAME% || exit /b 1

if exist "C:\jzintv\rom\exec.bin" (
    jzintv -e C:\jzintv\rom\exec.bin -g C:\jzintv\rom\grom.bin %BASENAME%.bin
) else (
    echo Warning: ROM files not found
    jzintv %BASENAME%.bin
)
```

---

## Option 3: MSYS2/MinGW (Compile from Source)

For those who want to compile tools from source on Windows.

### Step 1: Install MSYS2

1. Download from: https://www.msys2.org/
2. Run installer and follow prompts
3. Install to default location: `C:\msys64\`

### Step 2: Update MSYS2

Open "MSYS2 MSYS" from Start Menu:

```bash
pacman -Syu
```

Close and reopen MSYS2, then run again:

```bash
pacman -Su
```

### Step 3: Install Development Tools

```bash
pacman -S base-devel git mingw-w64-x86_64-toolchain \
    mingw-w64-x86_64-SDL bison flex
```

### Step 4: Build IntyBASIC

```bash
cd /c/
git clone https://github.com/nanochess/IntyBASIC.git
cd IntyBASIC
make
cp intybasic.exe /mingw64/bin/
```

### Step 5: Build jzintv

```bash
cd /c/
git clone https://github.com/lutris/jzintv.git
cd jzintv
make -f Makefile.w32

# Copy binaries
cp bin/*.exe /mingw64/bin/
```

### Step 6: Add to Windows PATH

Add `C:\msys64\mingw64\bin` to your Windows PATH (see Option 2 instructions).

---

## Option 4: Docker Desktop

### Step 1: Install Docker Desktop

1. Download from: https://www.docker.com/products/docker-desktop
2. Install and restart computer
3. Enable WSL2 backend when prompted

### Step 2: Build Container

Open PowerShell in your project directory:

```powershell
cd path\to\intvbasic-test
docker build -t intybasic-dev .
```

### Step 3: Run Container

```powershell
docker run -it --rm -v ${PWD}:/workspace intybasic-dev
```

Or use docker-compose:

```powershell
docker-compose run intybasic
```

### Step 4: Use the Environment

Inside the container:

```bash
# Build a program
intybuild examples/hello.bas

# View files (they persist on your Windows machine)
ls -la
```

---

## Development Workflow (All Options)

### 1. Create a Program

Create `test.bas`:

```basic
' Simple test program
main:
    CLS
    PRINT AT 100 COLOR 7, "HELLO WINDOWS"

loop:
    WAIT
    GOTO loop
```

### 2. Compile

**WSL/MSYS2/Docker:**
```bash
intybuild test.bas
```

**Native Windows:**
```cmd
intybuild.bat test.bas
```

**Manual:**
```cmd
intybasic test.bas test.asm
as1600 -o test.bin test.asm
```

### 3. Run

```cmd
jzintv test.bin
```

Or use the helper script:
```cmd
intyrun.bat test.bas
```

---

## Editors for Windows

### Recommended Code Editors

1. **Visual Studio Code** (Free)
   - Download: https://code.visualstudio.com/
   - Extensions to install:
     - "WSL" (if using WSL)
     - Generic syntax highlighting works fine

2. **Notepad++** (Free)
   - Download: https://notepad-plus-plus.org/
   - Lightweight and fast

3. **Sublime Text** (Free trial)
   - Download: https://www.sublimetext.com/

### Basic Syntax Highlighting

For VS Code, create `.vscode/settings.json`:

```json
{
  "files.associations": {
    "*.bas": "basic"
  }
}
```

---

## Troubleshooting

### "command not found" in WSL

Make sure tools are in your PATH:
```bash
export PATH="$HOME/intybasic-test/bin:$PATH"
```

### "is not recognized" in Windows

Check your PATH includes:
- `C:\intybasic`
- `C:\jzintv\bin`

Restart Command Prompt after changing PATH.

### WSL can't access Windows drives

Windows drives are mounted at `/mnt/`:
```bash
cd /mnt/c/Users/YourName/Documents
```

### Docker container can't find files

Make sure you're mounting the correct directory:
```powershell
docker run -it --rm -v ${PWD}:/workspace intybasic-dev
```

### jzintv crashes or won't start

1. Ensure ROM files are in correct location
2. Try specifying ROM files explicitly:
   ```cmd
   jzintv -e C:\jzintv\rom\exec.bin -g C:\jzintv\rom\grom.bin game.bin
   ```

---

## Quick Reference

### WSL Commands

```bash
# Navigate to Windows directory
cd /mnt/c/Users/YourName/Documents/intybasic

# Edit with Windows editor (file will open in default .bas editor)
explorer.exe myprogram.bas

# Build and run
intybuild myprogram.bas
```

### Windows Commands

```cmd
# Build program
intybuild.bat myprogram.bas

# Run program
jzintv myprogram.bin

# View assembly output
type myprogram.asm | more
```

---

## Next Steps

1. **Read the docs**: See `INTYBASIC_REFERENCE.md`
2. **Try examples**: Check `examples/` folder
3. **Join community**: Visit AtariAge Intellivision Programming forum
4. **Start coding**: Begin with simple programs and experiment!

---

**Recommended Setup**: WSL2 + VS Code
- Best development experience
- Native Linux performance
- Windows integration
- Free and well-supported

**Simplest Setup**: Native Windows with pre-built binaries
- No compilation needed
- Quick to get started
- May be slightly outdated

Choose what works best for you!
