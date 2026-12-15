`timescale 1ns/1ps

module immediate_generator_tb;
    reg[31:0] instruction;
    wire [31:0] immediate;

    immediate_generator dut (
        .instruction(instruction),
        .immediate(immediate)
    );

    initial begin
        //test 1: I-type positive immediate extraction (ADDI x3, x1, 27), for now only doing immediate extraction
        instruction = 32'h01B08193; // binary: 000000011011 00001 000 00011 0010011
        #1
        if (immediate === 32'd27)
            $display("Test 1 successful. Immediate = %0d", $signed(immediate));
        else 
            $display("Test 1 unsuccessful. Instead of 27, immediate = %0d", $signed(immediate));

        //test 2: I-type negative immediate extraction (ADDI x3, x1, -27), for now only doing immediate extraction
        instruction = 32'hFE508193;
        #1
        if (immediate === -32'sd27)
            $display("Test 2 successful. Immediate = %0d", $signed(immediate));
        else
            $display ("Test 2 unsuccessful. Instead of -27, immediate = %0d", $signed(immediate));

        //test 3: S-type immediate extraction (SW x3, x1, -77), for now we only test whether it can extract the immediate
        instruction = 32'hFA30A9A3;
        #1
        if(immediate === -32'sd77)
            $display("Test 3 successful. Immediate = %0d", $signed(immediate));
        else
            $display("Test 3 unsuccessful. Instead of -77, immediate = %0d", $signed(immediate));
        
        //test 4: B-type immediate extraction (BEQ x1, x3, 2700), for now only doing immediate extraction
        instruction = 32'h283086E3;
        #1
        if(immediate === 32'd2700)
            $display("Test 4 successful. Immediate = %0d", $signed(immediate));
        else
            $display("Test 4 unsuccessful. Instead of 2700, immediate = %0d", $signed(immediate));
        
        //test 5: U-type immediate extraction (LUI x3, 27), for now only testing immediate extraction
        instruction = 32'h0001B1B7; //20-bit immediate extracted: 27. 12 0-bits will be appended, making it 27 x 2^12 = 110592
        #1
        if(immediate === 32'd110592)
            $display("Test 5 successful. Immediate = %0d", $signed(immediate));
        else
            $display("Test 5 unsuccessful. Instead of 110592, immediate = %0d", $signed(immediate));

        //test 6: J-type immediate extraction (JAL x3, -2712), for now only doing immediate extraction
        instruction = 32'hD68FF1EF;
        #1
        if (immediate === -32'sd2712)
            $display("Test 6 successful. Immediate = %0d", $signed(immediate));
        else
            $display("Test 6 unsuccessful. Instead of -2712, immediate = %0d", $signed(immediate));

        //test 7: No immediate case; testing R-type (ADD x3, x1, x2), where there is no immediate
        instruction = 32'h002081B3;
        #1
        if (immediate === 32'd0)
            $display("Test 7 successful. %0d immediate recognised", $signed(immediate));
        else
            $display("Test 7 unsuccessful. Instead of 0 immediate, immediate = $0d", $signed(immediate));

        $finish;
    end
endmodule