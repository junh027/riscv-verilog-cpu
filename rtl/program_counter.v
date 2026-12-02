module program_counter (
    input wire clk, //1 bit port determining program counter update timing
    input wire reset, //1 bit port returning the program counter (PC) to address 0
    input wire [31:0] pc_next,
    output reg [31:0] pc_current
);
