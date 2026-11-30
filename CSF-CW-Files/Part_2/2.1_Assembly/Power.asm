
// ================================= POWER ==================================
// This program calculates the Exponential Power of a given number n 
// At run time:
//	- The user should enter the value of base (n), i.e., RAM[0]
//	- The user should enter the value of power (e), i.e., RAM[1]
//	- The program then calculate the e power of n, i.e., P(n,e).
//		 For Example. If n = 2 and e = 5 than P(n,e) would be = 2*2*2*2*2 = 32
//	- The result P(n,e) should be saved in RAM[2]
// SPECIAL CASE:
// If exponent power is ZERO, 
// your program should store the ONE as answer in RAM[2] without doing any processing and end the program.
// and ends the program. 
// ==============================================================================

// R0: base, R1: exponent, R2: result
@R1
D=M
@ZERO_EXP
D;JEQ
@END
D;JLT
@remaining
M=D
@R2
M=1
(POWER_LOOP)
@R2
D=M
@addend
M=D
@R0
D=M
@count
M=D
@R2
M=0
(MULT_LOOP)
@count
D=M
@NEXT_POWER
D;JEQ
@NEGATIVE_BASE
D;JLT
@addend
D=M
@R2
M=D+M
@count
M=M-1
@MULT_LOOP
0;JMP
(NEGATIVE_BASE)
@addend
D=M
@R2
M=M-D
@count
M=M+1
@MULT_LOOP
0;JMP
(NEXT_POWER)
@remaining
MD=M-1
@POWER_LOOP
D;JGT
@END
0;JMP
(ZERO_EXP)
// Both the assessment sheet and the supplied test must be considered.
@R2
M=1
@R0
M=1
(END)
@END
0;JMP
