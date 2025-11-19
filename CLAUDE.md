# IntyBASIC Test Project - Claude Context

## Project Overview

This repository is a learning and testing environment for **IntyBASIC**, a BASIC programming language compiler for the Intellivision video game console.

### What is IntyBASIC?

IntyBASIC is an integer BASIC cross-compiler that:
- Targets the Intellivision gaming console (1979-1990)
- Compiles BASIC code to CP1610 assembly language
- Allows game development without writing assembly
- Created by Óscar Toledo Gutiérrez (nanochess)
- Current version: 1.5.1 (May 2025)

### What is Intellivision?

The Intellivision was a home video game console released by Mattel Electronics in 1979, competing with the Atari 2600. It featured:
- 16-bit CP1610 processor
- 8 hardware sprites (MOBs - Movable Object Blocks)
- 3-channel sound via General Instrument AY-3-8914 PSG
- Optional Intellivoice voice synthesis module
- 16-button controllers with directional disc

## Repository Structure

```
/
├── LICENSE                 # MIT License
├── INTYBASIC_REFERENCE.md # Comprehensive language reference
├── CLAUDE.md              # This file - context for AI assistants
└── [future directories]
    ├── /examples          # Example programs (planned)
    ├── /games             # Game projects (planned)
    └── /assets            # Graphics, sounds, data (planned)
```

## Key Documentation

### Internal Documentation
- **INTYBASIC_REFERENCE.md** - Complete language reference with syntax, commands, and examples

### External Resources
- **Official Website**: https://nanochess.org/intybasic.html
- **GitHub Repository**: https://github.com/nanochess/IntyBASIC
- **Community Forums**: AtariAge Intellivision Programming section
- **Intellivision Revolution**: https://intellivisionrevolution.com/intybasic

## IntyBASIC Quick Reference

### File Extension
- Source files use `.bas` extension

### Basic Program Structure
```basic
' Comments start with single quote
DIM variables_here

main:
    ' Initialization
    CLS

game_loop:
    ' Game logic here

    ' Always sync with video frame
    WAIT
    GOTO game_loop
```

### Essential Commands
- `CLS` - Clear screen
- `PRINT AT position COLOR color "text"` - Display text
- `SPRITE index, x, y, frame` - Position sprite
- `SOUND channel, frequency, volume` - Play sound
- `WAIT` - Synchronize with video frame (60Hz NTSC, 50Hz PAL)
- `CONT1.UP/DOWN/LEFT/RIGHT/BUTTON` - Read controller input

### Variable Types
- **8-bit**: Standard variables (e.g., `score`, `x`, `y`)
- **16-bit**: Prefixed with `#` (e.g., `#large_value`)
- **Arrays**: Declared with `DIM array(size)`

## Development Workflow

### Typical Build Process
1. Write source code in `.bas` file
2. Compile with IntyBASIC: `intybasic input.bas output.asm`
3. Assemble with as1600: `as1600 output.asm -o output.bin`
4. Test with jzintv emulator: `jzintv output.bin`
5. Deploy to real hardware via flash cartridge

### Compiler Options
- `--jlp` - Enable JLP memory expansion (16-bit variable expansion)
- `--cc3` - Enable Cuttle Cart 3 compatibility
- `--title "Name"` - Set ROM title

## Hardware Limitations

Understanding these constraints is crucial for IntyBASIC development:

### Display
- Resolution: 160×96 pixels (effective)
- 20×12 character grid (8×8 pixels per card)
- 16 colors available
- Color Stack mode or Foreground/Background mode

### Sprites (MOBs)
- Maximum 8 sprites on screen
- 8×8 or 8×16 pixel sizes
- Hardware collision detection
- Priority system for overlap

### Memory
- Limited RAM for variables (179 8-bit vars standard)
- GRAM for custom graphics (64 cards)
- ROM for program code

### Audio
- 3 tone channels
- 3 noise channels (shared with tones)
- Simple envelope control
- Optional Intellivoice for speech

### Input
- Up to 4 controllers
- 16-button keypad per controller
- 16-direction disc
- 4 side buttons (3 commonly used)

## Common Patterns

### Game Loop
```basic
main:
    ' Initialize game state
    GOSUB init_game

game_loop:
    GOSUB handle_input
    GOSUB update_logic
    GOSUB draw_screen
    WAIT
    GOTO game_loop
```

### Controller Input
```basic
PROCEDURE handle_input
    IF CONT1.UP THEN player_y = player_y - 1
    IF CONT1.DOWN THEN player_y = player_y + 1
    IF CONT1.LEFT THEN player_x = player_x - 1
    IF CONT1.RIGHT THEN player_x = player_x + 1
    IF CONT1.BUTTON THEN GOSUB fire_bullet
    RETURN
END
```

### Sprite Animation
```basic
DIM sprite_frame
sprite_frame = (FRAME / 8) % 4  ' Animate every 8 frames, 4 frames total
SPRITE 0, x, y, sprite_frame
```

### Score Display
```basic
PRINT AT 0 COLOR 7, "SCORE:", <>score
```

## Project Goals

This repository serves as a:
1. **Learning environment** for IntyBASIC programming
2. **Testing ground** for language features and techniques
3. **Example collection** demonstrating best practices
4. **Reference implementation** for common game patterns

## Future Directions

Potential areas for exploration:
- Simple games (Pong, Breakout, Space Invaders clones)
- Graphics conversion tools and workflows
- Music composition for Intellivision PSG
- Intellivoice integration examples
- Advanced techniques (bank switching, JLP features)
- Performance optimization patterns
- Collision detection algorithms
- Scrolling techniques

## Notes for AI Assistants

### When Working with IntyBASIC Code:
1. **Always include `WAIT`** in main loops to sync with video frame
2. **Remember sprite limit** of 8 MOBs maximum
3. **Use appropriate variable types**: `#` prefix for 16-bit values
4. **Close all structures**: `END IF`, `NEXT`, `WEND`, `LOOP`, `END`
5. **Consider memory limits**: 179 8-bit variables (standard mode)
6. **Frame rate**: NTSC = 60fps, PAL = 50fps
7. **Coordinate system**: X=0-159, Y=0-95 (approximate, sprite-dependent)

### Language Gotchas:
- IntyBASIC is **integer-only** (no floating-point)
- Arrays are **0-indexed**
- `GOSUB` only works with `PROCEDURE`, not labels
- String handling is limited compared to modern BASIC
- Case-insensitive keywords and identifiers

### Testing & Debugging:
- Use `PRINT <>variable` to display numeric values for debugging
- The `jzintv` emulator supports debugging features
- Sound/graphics issues often relate to timing (`WAIT` placement)
- Memory overflow often manifests as strange behavior

## References

This project references IntyBASIC v1.5.1 documentation. For the most current information:
- Check the official GitHub: https://github.com/nanochess/IntyBASIC
- Consult `manual.txt` in the IntyBASIC distribution
- Visit community forums for tips and support

## License

This project is licensed under the MIT License - see the LICENSE file for details.

---

**Last Updated**: 2025-11-19
**IntyBASIC Version**: 1.5.1
**Status**: Initial setup and documentation phase
