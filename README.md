# riscv-verilog-cpu
Individual Project: Designing and verifying a 32-bit RISC-V processor in Verilog to explore digital logic, computer architecture, RTL design and hardware simulation. 


How our CPU works
Program counter -> Instruction Memory -> Instruction Decoder -> Register File -> ALU
                                                             -> Control unit    

Program Counter: determines where to look (32 bit address)
Instruction Memory: determines what instruction is stored (32 bit instruction)
Instruction Decoder: extracts relevant information from the instruction 
Control Unit: using the information from instructions to coordinate the CPU

Different instruction types and their structure:
Type    [31:25]     [24:20]     [19:15]     [14:12]     [11:7]     [6:0]
R       funct7        rs2         rs1       funct3        rd       opcode
I       imm           imm         rs1       funct3        rd       opcode
S       imm           rs2         rs1       funct3        imm      opcode
B       imm           rs2         rs1       funct3        imm      opcode
U       imm           imm         imm        imm          rd       opcode
J       imm           imm         imm        imm          rd       opcode

Control unit outputs:
alu_control (4 bits)- Selects ALU operation
    0000 ADD
    0001 SUB
    0010 AND
    0011 OR
    0100 XOR
    0101 SLL
    0110 SRL
    0111 SRA
    1000 SLT
    1001 SLTU
alu_src_a (2 bits)- Selects the first ALU input
    00 Register File (read_data1)
    01 Current PC
    10 Zero
    11 Reserved
alu_src_b (1 bit)- Selects the second ALU input
    0 Register File (read_data2)
    1 Immediate Generator
reg_write (1 bit)- Decides whether the register file is allowed to write a value into the register
    0 Disable register writing
    1 Enable register writing
mem_write (1 bit)- Decides whether data will be written into the data memory
    0 Disable memory writing
    1 Enable memory writing
mem_read (1 bit)- Decides whether data memory needs to be called
    0 No memory read requested
    1 Memory read requested
result_src (2 bits)- Decides what value will be written in to the register file
    00 ALU result
    01 Data memory output
    10 Curent PC + 4
    11 Reserved
branch (1 bit)- Indicates whether the instruction is a conditional branch
    0 Non-conditional branch
    1 Conditional branch
jump (1 bit)- Indicates whether instruction requires an unconditional jump
    0 No unconditional jump
    1 Unconditional jump
jalr (1 bit)- Distinguish between JAL and JALR
    0 JAL
    1 JALR