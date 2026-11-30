@R1
M=1            //set default output to 1
@R0
D=M            //get input
@END
D;JLE          //if input<=0, stop

@factor
M=D            //factor=input

(FactorLoop)
@factor
D=M-1
@END
D;JLE          //if factor<=1, end

@factor
D=M
@count
M=D            //count=factor

@R1
D=M
@addend
M=D            //save previous output to addend

@R1
M=0            //reset output before multiplication

(MulLoop)
@addend
D=M
@R1
M=D+M          //output=output+addend

@count
MD=M-1         //count=count-1, D=count
@MulLoop
D;JGT          //if count>0, repeat addition

@factor
M=M-1          //factor=factor-1
@FactorLoop
0;JMP          //return to FactorLoop

(END)
@END
0;JMP          
