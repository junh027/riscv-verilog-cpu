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
        4'b0101: result = a << b[4:0]; //Shift left
        4'b0110: result = a >> b[4:0]; //Shift right
        4'b0111: result = $signed(a) >>> b[4:0]; //Arithmetic shift right
        4'b1000: result = $signed(a) < $signed(b);//(Signed) Check if less than; returns 1 if true, 0 if false
        4'b1001: result = a < b;//(Unsigned) Check if less than 
        default: result = 32'b0; //defines a default output
    endcase
end

endmodule

/* 
SLL: Shift left logical; shifting by n bits to the left multiplies
the original amount by 2^n
We do b[4:0] because b has 32 bits, and we only want to use the lowest 5 bits
We only need the lowest 5 bits because in a 32 bit system, 5 bits can represents
shift amounts from 0~31. 
*/
/* 
SRL: Shift right logical; shifting by n bits to the right divides 
the original amount by 2^n
*/
/*
SRA: Shift right arithmetic
SRL fills new bits formed from a right shift with 0
This is problematic if our original number represents a negative number
using two's complement
SRA preserves the sign by filling the empty positions with 1
*/