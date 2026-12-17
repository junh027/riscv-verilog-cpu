module control_unit (
    input wire [6:0] opcode,
    input wire [2:0] funct3,
    input wire [6:0] funct7,

    output reg [3:0] alu_control,
    output reg [1:0] alu_src_a,
    output reg alu_src_b,
    output reg reg_write,
    output reg mem_write,
    output reg mem_read,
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
        jalr = 1'b0;

        //linking opcode to instruction types
        case (opcode)
            7'b0110011: begin //R-type
                case (funct3)
                    3'b000: begin //ADD, SUB
                        //ADD
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0000; 
                            reg_write = 1'b1;
                        end

                        //SUB
                        else if (funct7 == 7'b0100000) begin
                            alu_control = 4'b0001;
                            reg_write = 1'b1;
                        end
                    end

                    3'b001: begin //SLL
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0101;
                            reg_write = 1'b1;
                        end
                    end

                    3'b010: begin //SLT
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b1000;
                            reg_write = 1'b1;
                        end
                    end

                    3'b011: begin //SLTU
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b1001;
                            reg_write = 1'b1;
                        end
                    end

                    3'b100: begin //XOR
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0100;
                            reg_write = 1'b1;
                        end
                    end

                    3'b101: begin //SRL, SRA
                        //SRL
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0110;
                            reg_write = 1'b1;
                        end

                        //SRA
                        else if (funct7 == 7'b0100000) begin
                            alu_control = 4'b0111;
                            reg_write = 1'b1;
                        end
                    end

                    3'b110: begin //OR
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0011;
                            reg_write = 1'b1;
                        end
                    end

                    3'b111: begin //AND
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0010;
                            reg_write = 1'b1;
                        end
                    end
        
                    default: begin
                    end
                endcase
            end

            7'b0010011: begin //I-type
                alu_src_b = 1'b1; //I-type instructions require an immediate

                case (funct3)
                    3'b000: begin //ADDI: Adding immediate value
                        alu_control = 4'b0000;
                        reg_write = 1'b1;
                    end

                    3'b001: begin //SLLI: Shift bits left by an immediate value
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0101;
                            reg_write = 1'b1;
                        end
                    end

                    3'b010: begin //SLTI: Return 1 if (signed) register<immediate
                        alu_control = 4'b1000;
                        reg_write = 1'b1;
                    end

                    3'b011: begin //SLTIU: Return 1 if (unsigned) register<immediate
                        alu_control = 4'b1001;
                        reg_write = 1'b1;
                    end
                    
                    3'b100: begin // XORI: Perfor XOR with an immedaite
                        alu_control = 4'b0100;
                        reg_write = 1'b1;
                    end

                    3'b101: begin //SRLI: Shift bits right, filling with 0; SRAI: Shift bits right, preserving the sign
                        //SRLI
                        if (funct7 == 7'b0000000) begin
                            alu_control = 4'b0110;
                            reg_write = 1'b1;
                        end

                        //SRAI
                        else if (funct7 == 7'b0100000) begin
                            alu_control = 4'b0111;
                            reg_write = 1'b1;
                        end
                    end

                    3'b110: begin //ORI: Perform OR with an immediate
                        alu_control = 4'b0011;
                        reg_write = 1'b1;
                    end

                    3'b111: begin //ANDI: Perform AND with an immedaite
                        alu_control = 4'b0010;
                        reg_write = 1'b1;
                    end

                    default: begin
                    end
                endcase
            end

            7'b0000011: begin //Load instructions
            end

            7'b0100011: begin //Store instructions
            end

            7'b1100011: begin //B-type
            end

            7'b0110111: begin //LUI
            end

            7'b0010111: begin //AUIPC
            end

            7'b1101111: begin //JAL
            end

            7'b1100111: begin //JALR
            end

            default: begin
            end
        endcase
    end 
endmodule
