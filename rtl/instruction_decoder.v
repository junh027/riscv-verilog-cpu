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
