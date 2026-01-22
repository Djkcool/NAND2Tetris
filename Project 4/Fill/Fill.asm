(START)
@KBD
D=M // Stores key data in D
// Jumps to blacken screen if key pressed (D > 0)
@BLACKCHK
D;JGT
// Jumps to clear screen if no key pressed (D = 0)
@CLEARCHK
D;JEQ

// Checks if first pixel is black if so blacks from stored pixel
// If not then blacks from the START
(BLACKCHK)
@SCREEN
D=M
// Checks if first pixel is black (D < 0), if so jumps to blacking stored pixel, otherwise resets from start
@BLACK
D;JLT
// Resets pointer (R0) to the first pixel
@SCREEN
D=A // Sets D to add of first pixel so can be stored in R0
@R0
M=D

// Blacks the current pixel (stored in R0) then goes back to START to check if key still pressed
(BLACK)
@R0
A=M // Loads the pixel stored in R0
M=-1 // Sets the pixel to black (-1)
@R0
M=M+1 // Iterates R0 by 1
// Unconditionally jumps to the pixel checker
@PIXELCHECK
0;JMP

// Checks if gone past number of pixels
(PIXELCHECK)
// Sets R1 to R0
@R0
D=M
@R1
M=D
@24608 // Sets mem add of last pixel
D=A
@R1
M=D-M // Gets the amount of pixels left
D=M
@RESET
D;JEQ // Jumps to RESET if runs out of pixels
// Goes back to START to check key press
@START
0;JMP

// Resets the current pixel back to the start
(RESET)
@SCREEN
D=A // Sets D to add of first pixel so can be stored in R0
@R0
M=D
@START
0;JMP

// Clears all the pixels to white then back goes back to the START (when no key is pressed)
(CLEARCHK)
@SCREEN
D=M
// Checks if first pixel is white (D = 0), if so jumps to clearing stored pixel, otherwise resets from start
@CLEAR
D;JEQ
// Resets pointer (R0) to the first pixel
@SCREEN
D=A // Sets D to add of first pixel so can be stored in R0
@R0
M=D

(CLEAR)
@R0
A=M // Loads the pixel stored in R1
M=0 // Sets the pixel to white
@R0
M=M+1 // Iterates R0 by 1
// Unconditionally jumps to the pixel checker
@PIXELCHECK
0;JMP