
// ================================= Factorial ==================================
// This program calculates the Factorial F of a given number n 
// At run time:
//	- The user should enter the value of n into R0., i.e., RAM[0]
//	- The program then calculate the factorial of n, i.e., F(n)=n!
//		F(n) = n*(n-1)*(n-2)*......*2*1
//	- The result F(n) should be saved in RAM[1]
//	- You should also consider the F(0) case.
// ==============================================================================


// R0: input, R1: result
@R1
M=1
@R0
D=M
@END
D;JLE
@factor
M=D
(FACTOR_LOOP)
@factor
D=M-1
@END
D;JLE
@factor
D=M
@count
M=D
@R1
D=M
@addend
M=D
@R1
M=0
(MULT_LOOP)
@addend
D=M
@R1
M=D+M
@count
MD=M-1
@MULT_LOOP
D;JGT
@factor
M=M-1
@FACTOR_LOOP
0;JMP
(END)
@END
0;JMP
