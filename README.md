# assignment2-register-analyzer

1) Overview
This programm showcases how processor works with registers, it tests them with different sizes, flags and operations and i checked those results in debugger.

2) Registers
General purpose registers are very fast and small storage inside the processor. They hold information this programm gives and takes.

RAX, AX ,AL and EAX. AX and AL are part of RAX and changing them changed RAX itself but in lowest 8 and 16 bits. EAX is a bit different because it clears 32 bits of rax so you dont care about old values.

list of special registers:

RIP: holds the address of the next instruction.

RFLAGS: stores information about the last result.

RSP: points to the top of the stack.

RBP: point to help find data

CS: code segment

DS: data segment

SS: segment with stack

ES: extra data segment  

3) Addresing
Operands: register operands are values in a register. Immediate operand is number written in instruction and memory operand is in brackets  and it reads value from address
Address parts: Base is start of the array and index is element number, scale is size of one element. Its 8 because each number is 8 bytes.

4) Flags 
ZF is 1 because 25-25 is 0 and CF is 1 after 3-5 since 5 is bigger so you need to borrow, SF is also 1 because top is 1. OF is 1 because 127+1 and it overflows.
Overflow means signed result doesnt fit and there is other term called carry which means unsigned result doesnt fit. CF stays 0 because max is 255 and 127+1 fits.

5) Bitwise 
AND gives 1 only when both bits are 1, OR gives when atleast one is 1. XOR gives 1 if both are different. NOT just flips 1 and 0 vice versa.

6) How to run

7) Reflection

   
