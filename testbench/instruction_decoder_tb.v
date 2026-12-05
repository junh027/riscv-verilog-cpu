`timescale 1ns/1ps

module instruction_decoder_tb;
    reg [31:0] instruction;
    wire [6:0] opcode;
    wire [4:0] rd;
    wire [2:0] funct3;
    wire [4:0] rs1;
    wire [4:0] rs2;
    wire [6:0] funct7;

    instruction_decoder dut(
        .instruction(instruction),
        .opcode(opcode),
        .rd(rd),
        .funct3(funct3),
        .rs1(rs1),
        .rs2(rs2),
        .funct7(funct7)
    );

    initial begin
        //test 1: ADD
        instruction = 32'h002081B3;//in binary: 00000000001000001000000110110011
        #1;

        if ((opcode === 7'b0110011) &&
            (rd === 5'd3) &&
            (funct3 === 3'b000) &&
            (rs1 === 5'd1) &&
            (rs2 === 5'd2) &&
            (funct7 === 7'b0000000))
            $display("Instruction decoding successful. Opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);
        else
            $display("Instruction decoding failed. Instruction decoded as: opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);
        
        //test2: SUB
        instruction = 32'h40218233;//in binary: 01000000001000011000001000110011
        #1;

        if((opcode === 7'b0110011) &&
            (rd === 5'd4) &&
            (funct3 === 3'b000) &&
            (rs1 === 5'd3) &&
            (rs2 === 5'd2) &&
            (funct7 === 7'b0100000))
            $display("Instruction decoding successful. opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);
        else
            $display("Instruction decoding failed. Instruction decoded as: opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);
        
        $finish;
    end
endmodule
