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
        ex) SW x3, x1, 100: 1. Read the contents of x1
                            2. Extract the immediate (100)
                            3. Calculate the destination memory address (x1+100)
                            4. Read and store the contens of x3 in data memory address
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
The immediate bits are: 
imm[12], imm[11], imm[10:5], imm[4:1], imm[0]
    -> imm[0] is always 0 because branch offsets are always encoded in multiple of 2 bytes
Forward branching is positive, backward branching is negative
    -> The sign bit must be replicated to ensure sign is always correct

U-type: Used when we want an immediate larger than the 12-bit immediate space available for I-type instructions
     31--12     , 11--7, 6--0
20-bit immediate   rd   opcode
Types of U-Type: 
    LUI (Load Upper Immediate): 20-bit immediate followed by 12 bits of zero
        Equivalent to multiplying by 2^12
    AUIPC (Add Upper Immediate to PC): Stores the expanded immediate in the destination register

J-type: Used for performing unconditional jumps in the PC
    JAL (Jump and Link): Unconditional jump to a PC of our choice, then returning/linking to the subsequent PC
        ex) JAL x1, 20: 1. Updates PC using the immediate (next=current+20)
                        2. Stores the address of the next instruction in the destination register (x1 = current+4)
  31,    30--21,    20,     19--12,  11--7, 6--0
imm[20] imm[10:1] imm[11] imm[19:12]  rd   opcode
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
