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
        //test 1: ADD (R)
        instruction = 32'h002081B3;//in binary: 00000000001000001000000110110011
        #1;

        if ((opcode === 7'b0110011) &&
            (rd === 5'd3) &&
            (funct3 === 3'b000) &&
            (rs1 === 5'd1) &&
            (rs2 === 5'd2) &&
            (funct7 === 7'b0000000))
            $display("ADD instruction decoding successful. Opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);
        else
            $display("ADD instruction decoding failed. Instruction decoded as: opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);
        
        //test2: SUB (R)
        instruction = 32'h40218233;//in binary: 01000000001000011000001000110011
        #1;

        if((opcode === 7'b0110011) &&
            (rd === 5'd4) &&
            (funct3 === 3'b000) &&
            (rs1 === 5'd3) &&
            (rs2 === 5'd2) &&
            (funct7 === 7'b0100000))
            $display("SUB instruction decoding successful. opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);
        else
            $display("SUB instruction decoding failed. Instruction decoded as: opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=%b", opcode, rd, funct3, rs1, rs2, funct7);

        //test 3: AND (R)
        instruction = 32'h0041F2B3;//in binary: 00000000010000011111001010110011
        #1;

        if((opcode === 7'b0110011) &&
            (rd === 5'd5) &&
            (funct3 === 3'b111) &&
            (rs1 === 5'd3) &&
            (rs2 === 5'd4) &&
            (funct7 === 7'b0000000))
            $display("AND instruction deciding successful. opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=$b", opcode, rd, funct3, rs1, rs2, funct7);
        else
            $display("AND instruction decoding failed. Instruction decoded as: opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, rs2=x%0d, funct7=$b", opcode, rd, funct3, rs1, rs2, funct7);
        
        //test 4: ADDI (I)
        instruction = 32'h00A08193;//in binary, 00000000101000001000000110010011
        #1;
        //immediate bit in this case is 10
        if((opcode === 7'b0010011) &&
            (rd === 5'd3) &&
            (funct3 === 3'b000) &&
            (rs1 === 5'd1) &&
            (rs2 === 5'd10) &&
            (funct7 === 7'b0000000))
            $display("ADDI instruction decoding successful. opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, immediate=%0d", opcode, rd, funct3, rs1, instruction[31:20]);
        else
            $display("ADDI instruction decoding failed. Instruction decoded as: opcode=%b, rd=x%0d, funct3=%b, rs1=x%0d, immediate=$0d", opcode, rd, funct3, rs1, instruction[31:20]);

        $finish;
    end
endmodule
