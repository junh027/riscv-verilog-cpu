/*
Creating a 32-bit Arithmetic logic unit (ALU)
ALU will perform arithmetic & logical operations on 32 bit operands
- "always" defines a block of proceduarl codes that executes whenever an event happens
- always @(*) -> @() specifies what triggers the block, * means the block runs for every change in a variable included the block 
*/

module alu(
    input wire [31:0] a, 
    input wire [31:0] b,
    input wire [3:0] alu_control, //has a selection of operations
    output reg [31:0] result 
);

always @(*) begin 
    case (alu_control)
        4'b0000: result = a+b; //defining 4'b0000 as addition
        4'b0001: result = a-b; 
        4'b0010: result = a&b; //AND
        4'b0011: result = a|b; //OR
        4'b0100: result = a^b; //XOR
        default: result = 32'b0; //defines a default output
    endcase
end

endmodule
