// Makes sure where result is stored will be empty (R2)
@R2
M=0
// Check if still remaining number of times to loop (R1 > 0)
(START)
@R1
D=M
@END
D;JEQ // If R1 = 0 no more need to add and ends program

// Adds 1 of R0 to R2 & minuses 1 from R1 (loop until R1 = 0)
@R0
D=M // D = R0
@R2
M=D+M // R2 = R0 + R2
// Minuses 1 from R1
@R1
M=M-1
// Goes back to start
@START
0;JMP

// End of the program (infinite loop)
(END)
@END
0;JMP
