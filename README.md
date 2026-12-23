# assignment2-register-analyzer

1) Overview
This programm showcases how processor works with registers, it tests them with different sizes, flags and operations and i checked those results in debugger.

2) Registers
General purpose registers are very fast and small storage inside the processor. They hold information this programm gives and takes.

RAX, AX ,AL and EAX. AX and AL are part of RAX and changing them changed RAX itself but in lowest 8 and 16 bits. EAX is a bit different because it clears 32 bits of rax so you dont care about old values.

| 64-bit | 32-bit | 16-bit | High 8 | Low 8 |
|---|---|---|---|---|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

| Instruction | RAX after it |
|---|---|
| `mov rax, 0x123456789ABCDEF0` | 0x123456789ABCDEF0 |
| `mov al, 0x55` | 0x123456789ABCDE55 |
| `mov ax, 0x1122` | 0x123456789ABC1122 |
| `mov eax, 0xAABBCCDD` | 0x00000000AABBCCDD |


<img width="1906" height="1020" alt="rax1" src="https://github.com/user-attachments/assets/bb2d72bd-4827-43c3-8231-249b7ab75679" />

<img width="1905" height="1016" alt="rax2" src="https://github.com/user-attachments/assets/a1d933c6-67ca-4683-8d1e-0e2e9e9b8bf7" />

<img width="1917" height="1016" alt="rax3" src="https://github.com/user-attachments/assets/f1f4e33a-b48e-4768-81b1-e3e995f53aa7" />

<img width="1905" height="1016" alt="rax4" src="https://github.com/user-attachments/assets/e0e99af7-7317-4a1c-aeaf-4c42f23fbfbd" />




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

| Instruction | Destination | Source | Mode |
|---|---|---|---|
| `mov rax, rbx` | RAX | RBX | register |
| `mov rcx, 100` | RCX | 100 | immediate |
| `mov rdx, 0x1234` | RDX | 0x1234 | immediate |

Address = base + index * scale + displacement

Operands: register operands are values in a register. Immediate operand is number written in instruction and memory operand is in brackets  and it reads value from address
Address parts: Base is start of the array and index is element number, scale is size of one element. Its 8 because each number is 8 bytes.
Displacement is a fixed number of bytes added to address so its "displaced", [rbx+8] for example skips first element straight to second

| Mode | Instruction | Result |
|---|---|---|
| Direct | `mov rax, [numbers]` | 10 |
| Register indirect | `mov rax, [rbx]` | 10 |
| Based-indexed | `mov rax, [rbx + rcx*8]`, RCX = 2 | 30 |
| Displacement | `mov rax, [rbx + 8]` | 20 |
| Indexed + displacement | `mov rax, [rbx + rcx*8 + 8]`, RCX = 1 | 30 |
| Based-indexed | `mov rax, [rbx + rcx*8]`, RCX = 4 | 50 |


4) Flags 

| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

ZF is 1 because 25-25 is 0 and CF is 1 after 3-5 since 5 is bigger so you need to borrow, SF is also 1 because top is 1. OF is 1 because 127+1 and it overflows.
Overflow means signed result doesnt fit and there is other term called carry which means unsigned result doesnt fit. CF stays 0 because max is 255 and 127+1 fits.


<img width="1912" height="1025" alt="flags1" src="https://github.com/user-attachments/assets/267e5d07-873d-4881-bb4c-ba848b3dcb3d" />

<img width="1902" height="1021" alt="flags2" src="https://github.com/user-attachments/assets/588d4663-0fbf-4d2a-81dc-b1e70beca001" />

<img width="1896" height="1012" alt="flags3" src="https://github.com/user-attachments/assets/ec943fba-b7de-41a7-b06c-6a1ea53f8a97" />




5) Bitwise 
AND gives 1 only when both bits are 1, OR gives when atleast one is 1. XOR gives 1 if both are different. NOT just flips 1 and 0 vi toce versa but  processor designers decided to make it not actually change flags

| Operation | A | B | Result |
|---|---|---|---|
| AND | 0x3C = 0011 1100 | 0x0F = 0000 1111 | 0x0C = 0000 1100 |
| OR | 0x3C = 0011 1100 | 0x0F = 0000 1111 | 0x3F = 0011 1111 |
| XOR | 0x3C = 0011 1100 | 0x0F = 0000 1111 | 0x33 = 0011 0011 |
| NOT | 0x3C = 0011 1100 | - | 0xC3 = 1100 0011 |

<img width="1911" height="1020" alt="and" src="https://github.com/user-attachments/assets/1b98ed69-f57c-447a-a294-d1ce82dc46c4" />

<img width="1905" height="1016" alt="not" src="https://github.com/user-attachments/assets/c6a560d7-f15b-4cfb-ae88-d0c7e90cf9bf" />

<img width="1902" height="1015" alt="or" src="https://github.com/user-attachments/assets/334bb5c5-9687-495b-b480-58e53366459a" />

<img width="1910" height="1017" alt="xor" src="https://github.com/user-attachments/assets/95677d1a-0503-4056-8992-f888fe2e9175" />



6) How to run
1. Install SASM.
2. In Settings, Build, choose NASM and x64.
3. Open the source file with File, Open. Source file: `src/register_analyzer.asm`
4. Build and run it. It doesnt print anything because the results are in registers and memory.
5. Put breakpoints, i marked them with comment BP, then start debugging

7) Reflection

This was a great practice for understanding registers. Everything neccesary like flags and logical operators like AND or XOR became much more clear since they became from abstract "something" to actual stuff i got to use. Assembler still a bit unintuitive to me but its matter of expirience. Managing a lot of images was frustrating though.

• How addressing modes provide access to memory.

It uses start address of array and adds index to access elements.

• Why processor flags are important.

Because programm looks at them to make decisions. 

• Practical applications of bitwise operations.

Its used in real life as well, like any app has settings to turn on and off something. Bit can represent those settings.

   
