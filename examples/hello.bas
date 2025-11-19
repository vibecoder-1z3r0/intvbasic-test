' Hello World program for Intellivision
' IntyBASIC example

main:
    CLS
    PRINT AT 100 COLOR 7, "HELLO WORLD"
    PRINT AT 120 COLOR 6, "FROM INTYBASIC"
    
loop:
    WAIT
    GOTO loop
