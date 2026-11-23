/*
This is to introduce sequential into the CPU
Instead of combinational logic (as seen in the ALU), the register file will 
update its stored value depending on the clock (switches between 1, 0). 
In other words:
The ALU would receive new values and the result depends only 
on the current inputs. The "always @(*)" ensures this.
Our register can store data, and will update its stored value on the rising 
clock edge- this is considering writing is enabled.
*/

module register_file (
    input wire clk, //Introducing a clock so we can tie updates to the register to it
    input wire write_enable, //1 bit signal where 1: Writing permitted, 0: Writing not permitted

    input wire [4:0] read_address1, //Telling our register file which register we want to receive data from
    input wire [4:0] read_address2,
    input wire [4:0] write_address, //Selects which register shoudl receive new data

    input wire [31:0] write_data, //The new data (32-bit value) we want to store

    output wire [31:0] read_data1, //The value retrieved from the selected register
    output wire [31:0] read_data2,
);

/*
Creating an array 32 32-bit storage locations
[31:0]: Width of each stored value
[0:31]: How many entries our array contains
*/

reg [31:0] registers [0:31]; 

/*
"assign" replaces the "always @(*)"" used for combinational logic
assign creates a continuous assignment, meaning the output continues to reflect the given value
*/

assign read_data1 = (read_address1 == 5'd0) ? 32'd0 : registers[read_address1];
assign read_data2 = (read_address2 == 5'd0) ? 32'd0 : registers[read_address2];

//Now implementing the write logic... (should only write if clock experiences a rising edge)
always @(posedge clk) begin //posedge: positive edge; Statement inside hte block executes when clock transitions from 0->1
    if (write_enable && write_address!=5'd0) begin //Register x0 is hardwired to zero
        registers[write_address] <= write_data; //Stores write_data in the selected register
    end
end

endmodule

/*
<= means "nonblocking assignment"
Nonblocking assignments evaluates the RHS using the values present when the block executes, then 
schedules the updates for later in the same simulation time step

condition ? value_if_true : value_if_false means...
If condition is met, output zero
Otherwise, output the value stored in the selected register
ex) 
(read_address1==5'd0) ? 32'd0 : registers[read_address1]
If read_address1 equals 0, output the value 0
Otherwise output the value stored in the selected register
*/
