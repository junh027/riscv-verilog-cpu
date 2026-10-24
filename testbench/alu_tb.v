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
We will test whether our ALU porperly comput 10+5=15
*/
    initial begin
        a = 32'd10;
        b = 32'd5;
        alu_control = 4'b0000;

        #10;
        if (result !== 32'd15)
            $display("Test 1 Failed");
        else
            $display("Test 1 Passed");

        $finish;
end
endmodule
