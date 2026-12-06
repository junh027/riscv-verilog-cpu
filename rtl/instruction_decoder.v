/*
R-type (Register): Operations between registers
I-type (Immediate): Immediate operations, loads and indirect jumps
S-type (Store): Writing data to memory
B-type (Branch): Conditional branching
U-type (Upper immediate): Loading upper immediate values
J-type (Jump): Unconditional PC-relative jumps

R-type 
31---25, 24---20, 19---15, 14---12, 11---7, 6----0
 7 bit    5 bit    5 bit    3 bit    5 bit   7 bit
funct7     rs2      rs1     funct3    rd     opcode
opcode: Operation code; Identifies the general instruction category
rd: Destination register; Register where the result is stored
rs1: Source register 1; Register containing the first operand
rs2: Source register 2; Register containing the second operand
funct3: Function field (3bit); Identifies the specific operation
funct7: Function field (7bit); Further distinguishes between operation

I-type: Functions including 1 register value and new, "immediate" value
31---20, 19---15, 14---12, 11----7, 6----0
 12 bit  5 bit     3 bit    5 bit    7 bit
imm[11:0] rs1      funct3     rd    opcode  
imm[11:0]: Immediate bits; Encoding a constant value directly into the instruction

S-type: Used to store data from register into data memory
    SB: Store bit (8 bits)
    SH: Store halfword (16bits)
    SW: Store word (32 bits)
31---25, 24---20, 19---15, 14---12, 11---7, 6---0
 7 bits   5 bits   5 bits   3 bits  5 bits  7 bits
imm[11:5]  rs2      rs1    funct3  imm[4:0]  opcode
rs1: Register with the base memory address
rs2: Regster with the data that will be stored
imm[11:5]: Upper 7 bits of the immediate
imm[4:0]: Lower 5 bits of the immedate

B-type: Used for conditional branching- allows CPU to change which instruction it executes
Branching: How a CPU makes decisions about which instruction to execute next
    BEQ: Branch if equal; rs1 == rs2
        ex) BEQ x1, x2, 16: If x1=x2, PC_next = PC_current + 16 ;; if x1!=x2, PC_next = PC_current + 4 (default)
    BNE: Branch if not equal; rs1 != rs2
    BLT: Branch if less than; rs1 < rs2 (signed)
    BGE: Branch if greater/equal; rs1 >= rs2
    BLTU: Branch if less than (unsigned); rs1 < rs2 (unsigned)
    BGEU: Branch if greater/equal (unsigned); rs1 >= rs2 (unsigned)
  31     , 30---25, 24---20; 19---15, 14---12, 11---8,   7    , 6---0
imm[12]   imm[10:5]   rs2      rs2    funct3  imm[4:1] imm[11]  opcode

*/

module instruction_decoder(
    input wire [31:0] instruction, 
    output wire [6:0] opcode,
    output wire [4:0] rd,
    output wire [2:0] funct3,
    output wire [4:0] rs1,
    output wire [4:0] rs2,
    output wire [6:0] funct7
);
    //Dissecting the 32-bit instruction 
    assign opcode = instruction[6:0];
    assign rd = instruction[11:7];
    assign funct3 = instruction[14:12];
    assign rs1 = instruction[19:15];
    assign rs2 = instruction[24:20];
    assign funct7 = instruction[31:25];

endmodule
