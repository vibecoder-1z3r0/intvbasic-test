# IntyBASIC Test Project

A learning and testing environment for **IntyBASIC**, the BASIC programming language for the Intellivision video game console.

## What is This?

This repository provides:
- 📚 Complete IntyBASIC language reference
- 🛠️ Automated setup scripts for development tools
- 📝 Example programs and best practices
- 🐳 Docker containerized development environment
- 📖 Comprehensive documentation

## Quick Start

### Choose Your Platform

<table>
<tr>
<td><b>Linux/Mac</b></td>
<td>

```bash
./setup.sh
```
</td>
</tr>
<tr>
<td><b>Windows (WSL2)</b></td>
<td>

```bash
./setup.sh
```
</td>
</tr>
<tr>
<td><b>Docker</b></td>
<td>

```bash
docker-compose build
docker-compose run intybasic
```
</td>
</tr>
<tr>
<td><b>Windows (Native)</b></td>
<td>
See <a href="SETUP_WINDOWS.md">SETUP_WINDOWS.md</a>
</td>
</tr>
</table>

### Your First Program

```basic
' hello.bas - Hello World for Intellivision
main:
    CLS
    PRINT AT 100 COLOR 7, "HELLO WORLD"

loop:
    WAIT
    GOTO loop
```

Build and run:
```bash
intybuild hello.bas    # Compile to binary
intyrun hello.bas      # Compile and run in emulator
```

## What is IntyBASIC?

IntyBASIC is an **integer BASIC compiler** that allows you to create games for the **Intellivision**, a classic gaming console from 1979, without writing assembly code.

### Features

- 🎮 Full access to Intellivision hardware (sprites, sound, controllers)
- 🔢 8-bit and 16-bit integer variables
- 📊 Arrays and data structures
- 🎵 Music and sound effects support
- 🗣️ Intellivoice speech synthesis
- 💾 Flash memory support (JLP)
- ⚡ Fast compilation to CP1610 assembly

## Documentation

| Document | Description |
|----------|-------------|
| [SETUP.md](SETUP.md) | Complete setup guide for all platforms |
| [SETUP_WINDOWS.md](SETUP_WINDOWS.md) | Windows-specific setup instructions |
| [INTYBASIC_REFERENCE.md](INTYBASIC_REFERENCE.md) | Complete language reference |
| [CLAUDE.md](CLAUDE.md) | Project context for AI assistants |

## Repository Structure

```
intvbasic-test/
├── README.md                  # You are here
├── SETUP.md                   # Setup instructions
├── SETUP_WINDOWS.md           # Windows setup guide
├── INTYBASIC_REFERENCE.md     # Language reference
├── CLAUDE.md                  # AI assistant context
├── setup.sh                   # Automated setup script
├── Dockerfile                 # Docker container definition
├── docker-compose.yml         # Docker Compose configuration
├── examples/                  # Example programs
│   └── hello.bas             # Hello World example
├── tools/                     # Build tools (gitignored)
│   ├── IntyBASIC/            # IntyBASIC compiler source
│   └── jzintv/               # Emulator and SDK-1600 source
└── bin/                       # Compiled binaries (gitignored)
```

## Development Tools

This project includes three essential tools:

### 1. IntyBASIC Compiler
Compiles BASIC source code to CP1610 assembly.

```bash
intybasic source.bas output.asm
```

### 2. as1600 Assembler
Assembles CP1610 assembly to executable binaries.

```bash
as1600 -o game.bin game.asm
```

### 3. jzintv Emulator
Runs and tests your Intellivision programs.

```bash
jzintv game.bin
```

## Example Workflow

### 1. Write Code

Create `pong.bas`:
```basic
' Simple Pong-style game
DIM paddle_y, ball_x, ball_y

main:
    CLS
    paddle_y = 50
    ball_x = 80
    ball_y = 50

game_loop:
    ' Handle input
    IF CONT1.UP THEN paddle_y = paddle_y - 1
    IF CONT1.DOWN THEN paddle_y = paddle_y + 1

    ' Move ball
    ball_x = ball_x + 1
    IF ball_x > 150 THEN ball_x = 10

    ' Draw
    SPRITE 0, 10, paddle_y, 0
    SPRITE 1, ball_x, ball_y, 1

    WAIT
    GOTO game_loop
```

### 2. Build

```bash
# Automatic build
intybuild pong.bas

# Manual steps
intybasic pong.bas pong.asm
as1600 -o pong.bin pong.asm
```

### 3. Run

```bash
# With helper script
intyrun pong.bas

# Manual
jzintv pong.bin
```

## Learning Resources

### Official Resources
- **IntyBASIC Website**: https://nanochess.org/intybasic.html
- **GitHub Repository**: https://github.com/nanochess/IntyBASIC
- **Manual**: See `tools/IntyBASIC/manual.txt` after setup

### Community
- **AtariAge Forums**: https://forums.atariage.com/forum/145-intellivision-programming/
- **Intellivision Revolution**: https://intellivisionrevolution.com/intybasic

### Books
- **"Programming Games for Intellivision"** by Oscar Toledo Gutiérrez

## Hardware Overview

The Intellivision (1979-1990) featured:

| Component | Specification |
|-----------|---------------|
| **CPU** | 16-bit CP1610 @ 894.886 kHz (NTSC) |
| **RAM** | 1456 bytes (system) + 240 bytes (graphics) |
| **Display** | 159×96 pixels, 16 colors |
| **Sprites** | 8 hardware sprites (MOBs) |
| **Sound** | 3-channel AY-3-8914 PSG |
| **Input** | 16-direction disc + 12-button keypad |

## Language Quick Reference

### Essential Commands

```basic
' Screen and display
CLS                                    ' Clear screen
PRINT AT pos COLOR c, "text"          ' Print text
SPRITE num, x, y, frame               ' Draw sprite

' Control flow
IF condition THEN ... END IF
FOR i = 1 TO 10 ... NEXT i
WHILE condition ... WEND
GOSUB subroutine / RETURN

' Sound
SOUND channel, freq, volume           ' Play sound
MUSIC note1, note2, note3            ' Define music

' Input
IF CONT1.UP THEN ...                  ' Read controller
IF CONT1.BUTTON THEN ...              ' Read button

' Timing
WAIT                                  ' Sync with video frame
FRAME                                 ' Current frame number
```

### Variable Types

```basic
DIM score                 ' 8-bit variable (0-255)
DIM #large_value         ' 16-bit variable
DIM array(10)            ' Array with 11 elements (0-10)
CONST MAX_SPEED = 5      ' Constant
```

## Contributing

This is a learning repository. Feel free to:
- Add example programs to `examples/`
- Improve documentation
- Share tips and best practices
- Report issues or suggest improvements

## License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file.

IntyBASIC compiler is © 2014-2025 Oscar Toledo Gutiérrez.

## Acknowledgments

- **Oscar Toledo Gutiérrez (nanochess)** - Creator of IntyBASIC
- **Joe Zbiciak (intvnut)** - Creator of jzintv and SDK-1600
- **Intellivision community** - Ongoing support and development

## Getting Help

1. **Check documentation** - See files in this repository
2. **Read the manual** - `tools/IntyBASIC/manual.txt`
3. **Ask the community** - AtariAge Intellivision Programming forum
4. **Open an issue** - For problems with this repository

---

**Start developing retro games today!** 🎮👾

The Intellivision may be from 1979, but the fun is timeless.
