@R1
D=M            //get exponent
@ZERO_EXP
D;JEQ          //if exponent=0, go to ZERO_EXP
@END
D;JLT          //if exponent<0, stop

@remaining
M=D            //remaining=exponent
@R2
M=1            //set default output to 1

(POWER_LOOP)
@R2
D=M
@addend
M=D            //save previous output to addend

@R0
D=M
@count
M=D            //count=base

@R2
M=0            //reset output before multiplication

(MULT_LOOP)
@count
D=M
@NEXT_POWER
D;JEQ          //if count=0, finish multiplication
@NEGATIVE_BASE
D;JLT          //if count<0, use subtraction

@addend
D=M
@R2
M=D+M          //output=output+addend

@count
M=M-1          //count=count-1
@MULT_LOOP
0;JMP          //repeat addition

(NEGATIVE_BASE)
@addend
D=M
@R2
M=M-D          //output=output-addend

@count
M=M+1          //count=count+1
@MULT_LOOP
0;JMP          //return to multiplication loop

(NEXT_POWER)
@remaining
MD=M-1         //remaining=remaining-1, D=remaining
@POWER_LOOP
D;JGT          //if remaining>0, repeat multiplication
@END
0;JMP          //finish calculation

(ZERO_EXP)
@R2
M=1            //set output to 1
@R0
M=1            //set RAM[0] to 1 as required

(END)
@END
0;JMP          //stay at END
