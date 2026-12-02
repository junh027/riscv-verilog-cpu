`timescale 1ns/1ps

module register_file_tb;
    reg clk;
    reg write_enable;
    reg [4:0] read_address1;
    reg [4:0] read_address2;
    reg [4:0] write_address;
    reg [31:0] write_data;
    wire [31:0] read_data1;
    wire [31:0] read_data2;

    register_file dut (
        .clk(clk),
        .write_enable(write_enable),
        .read_address1(read_address1),
        .read_address2(read_address2),
        .write_address(write_address),
        .write_data(write_data),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    //Generating a clock
    initial clk = 0; //setting the clock to 0
    always #5 clk = ~clk; //wait 5ns, invert the clock and repeat

    //Testing our register file
    initial begin
        //test 1: register x5 = 67
        write_enable = 1'b1;
        write_address = 5'd5;
        write_data = 32'd67;
        read_address1 = 5'd5;
        read_address2 = 5'd0;

        #6; //we check at 6ns since the register updates at 5ns
        $display("Register x%0d = %0d", read_address1, read_data1);

        if (read_data1 === 32'd67)
            $display("Successfully wrote to and read register x5");
        else
            $display("Error: Writing and reading register x5 failed");

        //test 2: register x8 = 76, to check if both registers can be read simultaneously
        write_enable = 1'b1;
        write_address = 5'd8;
        write_data = 32'd76;
        read_address1 = 5'd0;
        read_address2 = 5'd8;

        #10; //wait another 10ns
        $display("Register x%0d = %0d", read_address2, read_data2);

        if (read_data2 === 32'd76)
            $display("Successfully wrote to and read register x8");
        else
            $display("Error: Writing and reading register x8 failed");

        //test 3: Ensure writing only occurs when write_enable = 1
        write_enable = 1'b0; //at 1'b0, program should not have permission to write
        write_address = 5'd5;
        write_data = 32'd99;//if write_enable doesn't work, register x5 will store 99
        read_address1 = 5'd5;

        #10;
        $display("Register x%0d = x%0d", read_address1, read_data1);

        if (read_data1 === 32'd67)
            $display("WRite enable protection successful");
        else
            $display("Write enable protection failed");

        //test 4: register x0 should always read 0
        write_enable = 1'b1;
        write_address = 5'b0;
        write_data = 32'd1;
        read_address1 = 5'b0;
        read_address2 = 5'b0; //check both read ports 
        
        #10
        $display("Register x0: x%0d", read_address1, read_data1);
        $display("Register x0: x%0d", read_address2, read_data2);

        if (read_data1 === 32'd0 && read_data2 === 32'd0)
            $display("Both read ports show x0 protection succeeded");
        else 
            $display("x0 protection failed");
        
        //test 5: changes should only happen on the rising clock edge 0->1
        write_enable = 1'b1;
        write_address = 5'd5;
        write_data = 32'd27;
        read_address1 = 5'd5;

        #1
        $display("At 36ns (1), x5 = %0d", read_data1);//currently at 1, x5 should remain 67 as before
        if (read_data1 === 27)
            $display("Register update timing incorrect");
        else
            #5
            $display("At 41ns (0), x5 = %0d", read_data1);//currently at 0, x5 should remain 67
            if (read_data1 === 27)
                $display("Register update timing incorrect");
            else
                #5
                $display("At 46ns (1), x5 = %0d", read_data1);//currently at 1, rising clock edge occurred so x5 should change to 27

        //test 6: ensuring registers update independently
        write_enable = 1'd1;
        write_address = 5'd2;
        write_data = 32'd72;
        read_address1 = 5'd2;
        read_address2 = 5'd5;
        
        #10
        $display("Register x2: %0d", read_data1);
        $display("Register x5: %0d", read_data2);

        if (read_data1 === 72 && read_data2 === 27)
            $display("Registers successfully functioning independently");
        else   
            $display("Registers failed to function independently");

        $finish;
    end

endmodule
