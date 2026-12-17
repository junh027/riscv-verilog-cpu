module control_unit (
    input wire [6:0] opcode,
    input wire [2:0] funct3,
    input wire [6:0] funct7,

    output reg [3:0] alu_control,
    output reg [1:0] alu_src_a,
    output reg alu_src_b,
    output reg reg_write
    output reg mem_write,
    output reg mem_read
    output reg [1:0] result_src,
    output reg branch,
    output reg jump,
    output reg jalr
);
    always @(*) begin
        //setting default values
        alu_control = 4'b0000;
        alu_src_a = 2'b00;
        alu_src_b = 1'b0;
        reg_write = 1'b0;
        mem_write = 1'b0;
        mem_read = 1'b0;
        result_src = 2'b00;
        branch = 1'b0;
        jump = 1'b0;
        jalr = 1'b1;

        //linking opcode to instruction types
        case (opcode)
            7'b011011: begin
            end

            7'b0010011: 
    end 
endmodule
