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
        
        #10
        $display("Register x0: %0d", read_data1);

        if (read_data1 ==== 32'd0)
            $display("x0 protections succeeded");
        else 
            $display("x0 protection failed");
        $finish;
    end

endmodule
