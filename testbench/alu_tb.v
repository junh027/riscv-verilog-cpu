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

        $finish;
end
endmodule
