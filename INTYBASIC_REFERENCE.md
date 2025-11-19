# IntyBASIC Reference Documentation

## Overview

**IntyBASIC** is an integer BASIC compiler for the Intellivision gaming console that:
- Runs as a cross-compiler on PC, Mac, or Linux
- Generates assembly code for the CP1610 processor
- Created by Óscar Toledo Gutiérrez (nanochess)
- Current version: 1.5.1 (May 2025)

## Resources

- **Official Website**: https://nanochess.org/intybasic.html
- **GitHub Repository**: https://github.com/nanochess/IntyBASIC
- **Manual Files**: `manual.txt` (English), `manual_es.txt` (Spanish)
- **Book**: "Programming Games for Intellivision" by Oscar Toledo Gutiérrez

## Variable Types

### 8-bit Variables
- Default variable type
- Maximum 179 available
- Initialize to 0 automatically
- Example: `a`, `score`, `lives`

### 16-bit Variables
- Prefixed with `#`
- Maximum 28 available (7962 with --jlp/--cc3)
- Example: `#position`, `#large_value`

### Variable Declaration
```basic
DIM variable              ' Declare single variable
DIM var(size)            ' Declare array
CONST name=expr          ' Define compile-time constant
SIGNED name              ' Specify signed variable
UNSIGNED name            ' Specify unsigned variable
```

## Control Flow Statements

### Branching
```basic
GOTO label               ' Jump to label
GOSUB label             ' Call subroutine (must be PROCEDURE)
RETURN                  ' Exit subroutine
ON expr GOTO label1,label2,...  ' Indexed jump
ON expr GOSUB label1,label2,... ' Indexed call
```

### Conditionals
```basic
IF condition THEN
    ' statements
ELSEIF condition THEN
    ' statements
ELSE
    ' statements
END IF

SELECT CASE expression
    CASE value1
        ' statements
    CASE value2
        ' statements
    CASE ELSE
        ' statements
END SELECT
```

### Loops
```basic
FOR variable = start TO end [STEP increment]
    ' statements
    EXIT FOR            ' Break from loop
NEXT variable

WHILE condition
    ' statements
    EXIT WHILE          ' Break from loop
WEND

DO
    ' statements
    EXIT DO             ' Break from loop
LOOP

DO WHILE condition
    ' statements
LOOP

DO UNTIL condition
    ' statements
LOOP
```

### Procedures
```basic
PROCEDURE name
    ' statements
    RETURN
END
```

## Data Definition

```basic
DATA constant_expr       ' Define static data
DATA PACKED string       ' Two characters per word
RESTORE label           ' Set data read pointer
READ var                ' Read from data table
DEF FN func=expr        ' Define macro function
```

## Display & Graphics

### Text Output
```basic
PRINT "text"                    ' Print text
PRINT AT expr "text"            ' Print at position
PRINT AT expr COLOR expr "text" ' Print with color
PRINT <>expr                    ' Print decimal number
POS(expr)                       ' Get current screen position
CLS                            ' Clear screen
```

### Screen Control
```basic
SCREEN label                    ' Fast screen copy
MODE 0,c1,c2,c3,c4             ' Set color stack mode
MODE 1                          ' Set foreground/background mode
SCROLL [x],[y],[direction]      ' Pixel scrolling
BORDER [color],[mask]           ' Set border properties
#BACKTAB(x)                     ' Screen buffer array
```

### Graphics Definition
```basic
DEFINE card,total,label         ' Load GRAM graphics
BITMAP "00000000"               ' Define bitmap data (8 chars)
BITMAP NORMAL                   ' Normal rendering
BITMAP INVERSE                  ' Inverse rendering
BITMAP MIRROR_X                 ' Mirror horizontally
```

### Sprites (MOBs)
```basic
SPRITE index,x,y,frame          ' Position sprite
#MOBSHADOW(x)                   ' Sprite buffer array (0-23)
```

## Sound & Music

### Sound Effects
```basic
SOUND channel,value,volume      ' Direct PSG control
' channel: 0-2 (tones), 3-5 (noise), 6-7 (ignored)
' value: frequency (0-4095)
' volume: 0-15
```

### Music Player
```basic
PLAY SIMPLE                     ' Activate simple music player
PLAY FULL                       ' Activate full music player
PLAY NONE                       ' Disable music player
PLAY label                      ' Play music sequence
PLAY VOLUME expr                ' Set music volume (0-15)
MUSIC note,note,note            ' Define music data
MUSIC.PLAYING                   ' Check if music playing
```

### Intellivoice
```basic
VOICE INIT                      ' Initialize voice module
VOICE PLAY label                ' Speak phrase
VOICE NUMBER expr               ' Speak number (0-99)
VOICE phrase[,phrase]           ' Define voice data
VOICE.AVAILABLE                 ' Check if voice available
VOICE.PLAYING                   ' Check if voice playing
```

## Input Reading

### Controller Input
```basic
CONT                            ' Read all controllers
CONT1, CONT2, CONT3, CONT4     ' Read specific controller

' Button detection (bitwise):
CONT.UP                         ' Directional disc up
CONT.DOWN                       ' Directional disc down
CONT.LEFT                       ' Directional disc left
CONT.RIGHT                      ' Directional disc right
CONT.BUTTON                     ' Any side button
CONT.B0, CONT.B1, CONT.B2      ' Specific side buttons
CONT.KEY                        ' Keypad pressed
```

### ECS Keyboard
```basic
ECS.AVAILABLE                   ' Check if ECS available
' Additional ECS keyboard functions available
```

## Memory & Flash (JLP)

### Flash Memory
```basic
FLASH INIT [SIZE const]         ' Initialize flash (const=2,4,8,16)
FLASH ERASE row                 ' Erase 256-word sector
FLASH READ row,VARPTR array(0)  ' Read sector to array
FLASH WRITE row,VARPTR array(0) ' Write array to sector
FLASH.FIRST                     ' First flash sector
FLASH.LAST                      ' Last flash sector
```

### Memory Access
```basic
PEEK(addr)                      ' Read memory word
VARPTR var                      ' Get variable address
VARPTR array(idx)               ' Get array element address
```

## Expressions & Operators

### Arithmetic Operators
```basic
+       ' Addition
-       ' Subtraction
*       ' Multiplication
/       ' Division
%       ' Modulo
```

### Bitwise Operators
```basic
AND     ' Bitwise AND
OR      ' Bitwise OR
XOR     ' Bitwise XOR
NOT     ' Bitwise NOT
```

### Comparison Operators
```basic
=       ' Equal
<>      ' Not equal
<       ' Less than
>       ' Greater than
<=      ' Less than or equal
>=      ' Greater than or equal
```

### Fixed-point Operators
```basic
+.      ' Fixed-point addition
-.      ' Fixed-point subtraction
```

### Type Conversion
```basic
SIGNED expr                     ' Convert to signed
UNSIGNED expr                   ' Convert to unsigned
```

## Built-in Functions

```basic
ABS(expr)                       ' Absolute value
SGN(expr)                       ' Sign (-1, 0, 1)
RAND                            ' Random 0-255 (passive)
RAND(range)                     ' Random 0 to range-1 (passive)
RANDOM(range)                   ' Random 0 to range-1 (forced update)
LEN(string)                     ' String length
PEEK(addr)                      ' Read memory
VARPTR var                      ' Get variable address
USR NAME(...)                   ' Call assembly function
```

## Assembly Integration

```basic
ASM code                        ' Insert raw assembly
ASM code: code: code           ' Multiple assembly lines
CALL NAME(expr)                ' Call assembly function (statement)
USR NAME(expr)                 ' Call function in expression
```

## Compiler Directives

### File Inclusion
```basic
INCLUDE "file.bas"              ' Include source file
```

### Memory Management
```basic
OPTION MAP [number]             ' Select memory map
SEGMENT [number]                ' Place code in memory segment
BANK [number]                   ' Select bank-switched memory
```

### Compiler Options
```basic
OPTION WARNINGS ON              ' Enable warnings
OPTION WARNINGS OFF             ' Disable warnings
OPTION EXPLICIT                 ' Require variable declarations
STACK_CHECK                     ' Enable stack overflow detection
```

### Frame Synchronization
```basic
ON FRAME GOSUB label            ' Set frame interrupt handler
WAIT                            ' Wait for next video frame
FRAME                           ' Current frame number
NTSC                            ' Console type (1=NTSC, 0=PAL)
```

## Compilation

### Command Line Usage
```bash
intybasic [options] input.bas output.asm [library_path]
```

### Common Options
```bash
--jlp               ' Enable JLP memory expansion
--cc3               ' Enable Cuttle Cart 3 compatibility
--title "Name"      ' Set program title
```

### Build Chain
1. **IntyBASIC**: Compile `.bas` to `.asm`
2. **as1600**: Assemble `.asm` to `.bin`
3. **jzintv**: Test with emulator

## Example Programs

### Hello World
```basic
CLS
PRINT AT 100 COLOR 7, "HELLO WORLD"
WAIT
GOTO main
```

### Simple Counter
```basic
DIM counter

main:
    CLS
    counter = 0

loop:
    PRINT AT 100, "COUNT:", <>counter
    counter = counter + 1
    WAIT
    GOTO loop
```

### Sprite Movement
```basic
DIM x, y

main:
    x = 80
    y = 50

game_loop:
    IF CONT1.UP THEN y = y - 1
    IF CONT1.DOWN THEN y = y + 1
    IF CONT1.LEFT THEN x = x - 1
    IF CONT1.RIGHT THEN x = x + 1

    SPRITE 0, x, y, 0
    WAIT
    GOTO game_loop
```

## Tips & Best Practices

1. **Initialize Variables**: Variables auto-initialize to 0, but explicit initialization improves readability
2. **Use WAIT**: Always sync with video frame to avoid tearing
3. **Optimize Loops**: Use FOR loops for fixed iterations, WHILE for conditions
4. **Sprite Limits**: Maximum 8 sprites (MOBs) can be displayed
5. **Memory**: Use --jlp or --cc3 for expanded memory when needed
6. **Arrays**: Declare with DIM, access with parentheses `array(index)`
7. **Procedures**: Use PROCEDURE/END for code organization and reusability
8. **Assembly**: Use ASM for performance-critical sections

## Common Pitfalls

- Forgetting `END IF`, `NEXT`, `WEND`, or `LOOP` terminators
- Not using `WAIT` causing screen tearing
- Exceeding 8 sprite limit
- Running out of 8-bit variable space (max 179)
- Forgetting `#` prefix for 16-bit variables
- Not handling NTSC vs PAL timing differences

## Additional Resources

- **IntyColor**: Tool for converting BMP images to IntyBASIC data
- **jzintv**: Intellivision emulator for testing
- **AtariAge Forums**: Community support and examples
- **Intellivision Revolution**: Tutorials and guides

---

*This reference is based on IntyBASIC v1.5.1 manual. For the most current information, visit the official repository at https://github.com/nanochess/IntyBASIC*
