`timescale 1ns/1ps

module alu_tb;
    reg [31:0] a;
    reg [31:0] b;
    reg [3:0] alu_control;
    wire [31:0] result;

    alu dut(
        .a(a), //format is .port_name(signal_name)
        .b(b),
        .alu_control(alu_control),
        .result(result)
    );

/* 
We will test whether our ALU works properly
*/
    initial begin
        //Testing addition
        a = 32'd10;
        b = 32'd5;
        alu_control = 4'b0000;

        #10;
        if (result !== 32'd15)
            $display("Addtion Test Failed");
        else
            $display("Addition Test Passed");

        //Testing subtraction
        a = 32'd10;
        b = 32'd5;
        alu_control = 4'b0001;
        #10
        if (result !== 32'd5)
            $display("Subtraction Test Failed");
        else
            $display("Subtraction Test Passed");
        
        //Testing AND
        a = 32'b1100;
        b = 32'b1010;
        alu_control = 4'b0010;
        #10
        if (result == 32'b1000)
            $display("AND Test Succeeded");
        else
            $display("AND Test Failed");

        //Testing OR
        a = 32'b1100;
        b = 32'b1010;
        alu_control = 4'b0011;
        #10
        if (result == 32'b1110)
            $display("OR Test Succeeded");
        else 
            $display("OR Test Failed");
        
        //Testing XOR
        a = 32'b1100;
        b = 32'b1010;
        alu_control = 4'b0100;
        #10
        if (result == 32'b0110)
            $display("XOR Test Succeeded");
        else
            $display("XOR Test Failed");

        //Testing SLL (shift left)
        a = 32'd4;
        b = 32'd2;
        alu_control = 4'b0101;
        #10
        if (result == 32'd16)
            $display("SLL Test Succeeded");
        else 
            $display("SLL Test Failed");

        //Testing SRL (shift right)
        a = 32'd16;
        b = 32'd3;
        alu_control = 4'b0110;
        #10
        if (result == 32'd2)
            $display("SRL Test Succecceeded");
        else 
            $display("SRL Test Failed");

        //Testing SRA (shift right arithmetic)
        a = -32'd8;
        b = 32'd2;
        alu_control = 4'b0111;
        #10
        if (result == -32'd2)
            $display("SRA Test Succeeded");
        else
            $display("SRA Test Failed");

        //Testing SLT (set less than)
        a = -32'd29;
        b = 32'd28;
        alu_control = 4'b1000;
        #10
        if (result == 32'd1)
            $display("SLT Test Succeeded");
        else 
            $display("SLT Test Failed");
        
        //Testing SLTU (set less than unsigned
        a = -32'd4294967266; //Has a value of 30 if unsigned
        b = 32'd31;
        alu_control = 4'b1001;
        if (result == 32'd1)
            $display("SLTU Test Succeeded");
        else
            $display("SLTU Test Failed");

        $finish;
end
endmodule
