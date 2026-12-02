`timescale 1ns/1ps

module program_counter_tb;
    reg clk;
    reg reset;
    reg [31:0] pc_next;
    wire [31:0] pc_current;//declared as a wire in the testbench as it receives outputs from the program counter

    program_counter dut(
        .clk(clk),
        .reset(reset),
        .pc_next(pc_next),
        .pc_current(pc_current)
    );
    
    //Making a clock
    initial clk = 0;
    always #5 clk = ~clk;

    //Testing our program counter
    initial begin
        //test 1: ensuring the reset function works as intended (setting pc = 0)
        reset = 1'b1;
        pc_next = 32'd4;//we set pc_next to 4 to verify that reset logic overrides what we write

        #6;
        $display("Current pc = %0d", pc_current);
        
        if (pc_current === 32'd0)
            $display("Initial reset successful! Test 1 passed successfully!");
        else
            $display("Initial reset failed :(");

        //test 2: ensuring pc updates correctly (reset disabled)
        reset = 1'b0;
        pc_next = 32'd4;

        #10;
        $display("Current pc = $0d", pc_current);

        if (pc_current === 32'd4) begin
            $display("PC update to 32'd4 successful");
            pc_next = 32'd8;
            #10;
            $display("Current pc = %0d", pc_current);
            if (pc_current === 32'd8) begin
                $display("PC update to 32'd8 successful");
                pc_next = 32'd12;
                #10
                $display("Current pc = %0d", pc_current);
                if (pc_current === 32'd12)
                    $display("PC update to 32'd12 successful. Test 2 passed successfully!");
                else
                    $display("PC update to 32'd12 failed");
            end
            else begin
                $display("PC update to 32'd8 failed");
            end
        end
        else begin
            $display("PC update to 32'd4 unsuccessful");
        end

        //test 3: ensure pc updates only occur on rising edges
        pc_next = 32'd27;

        #1//now at 37ns
        $display("Current pc = %0d", pc_current);
        
        if (pc_current === 32'd12)//32'd12 from previous test
            $display("At 37ns no issues in pc update timing");
        
        #4//now at 41ns (falling edge occurred)
        $display("Current pc = %0d", pc_current);
        
        if (pc_current === 32'd12)
            $display("At 41ns no issues in pc update timing");
        
        #5//now at 46ns (rising edge occurred)
        $display("Current pc = %0d", pc_current);

        if (pc_current === 32'd27)
            $display("At 46ns no issues in pc update timing. Test 3 passed successfuly!");

        //test 4: ensure reset function occurs on the rising edge
        reset = 1'b1;

        #1//now at 47ns
        if (pc_current !== 32'd27)
            $display("ERROR! Premature reset occurred");
        
        #4//now at 51ns
        if (pc_current !== 32'd27)
            $display("ERROR! Preature reset occurred. Reset occured on the falling edge!!!!");
        
        #5//56ns
        if (pc_current === 32'd0)
            $display("Reset function timing correct! Test 4 successful!!");


        $finish;
    end

endmodule

