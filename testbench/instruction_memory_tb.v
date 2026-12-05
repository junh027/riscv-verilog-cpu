/*
Verifying that our instruction memory module 
works as intended
*/

`timescale 1ns/1ps

module instruction_memory_tb;
    reg [31:0] address;
    wire [31:0] instruction;

    instruction_memory dut(
        .address(address),
        .instruction(instruction)
    );

    initial begin
        //test 1: loading up the program and mapping to address
        address = 32'd0; //calling instruction from 32'd0
        #1;

        $display("Address = %0d, Instruction = %h", address, instruction);
        
        if (instruction === 32'h002081B3)
            $display("32'd0 correctly mapped");
        else 
            $display("Failed to map to 32'd0");

        address = 32'd8; 
        #1;
        $display("Address = %0d, Instruction = %h", address, instruction);

        if (instruction === 32'h0041f2b3)
            $display("32'8 correctly mapped");
        else
            $display("Failed to map to 32'd8");

        address = 32'd4;
        #1;
        $display("Address = %0d, Instruction = %h", address, instruction);
        if (instruction === 32'h40218233)
            $display("32'd4 correctly mapped");
        else
            $display("Failed to map to 32'd4");

        $finish;
    end
endmodule
