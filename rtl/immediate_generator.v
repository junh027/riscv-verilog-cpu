/*
Immediate generator helps extract the immediate value from the instruction
This is needed since different instruction types have different structures
Immediate generator will differentiate between instruction types through the opcode
The opcode is always the first 7 bits ([6:0])
*/

module immediate_generator (
    input wire [31:0] instruction, 
    output reg [31:0 immediate]
);
    wire [6:0] opcode;
    assign opcode = instruction[6:0];

    always @(*) begin
        case (opcode)//this module depends on the value of opcode
            default: immediate = 32'd0;//sets a default output of 0 for when opcode doesn't match any defined cases
            
            /* I-type: 3 categories
            7'b0010011: Immediate arithmetic
            7'b0000011: Load
            7'b1100111: JALR */
            7'b0010011, 7'b0000011, 7'b1100111:
                immediate = {{20{instruction[31]}}, instruction[31:20]};
            
            /* S-type
            7'b0100011: SB, SH, SW */
            7'b0100011:
                immediate = {{20{instruction[31]}, instruction[31:25], instruction[11:7]}};
                
        endcase
    end
endmodule

/*
Verilog syntax:
Replication/Concantenation is done via curly brackets
{5{1'b1}} -> 5'b111111
{4'b1010, 4'b0101} -> 8'b10100101