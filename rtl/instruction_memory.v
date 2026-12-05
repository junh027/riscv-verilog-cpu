/* 
Instead of manually telling our CPU what to do through testbenches, 
instruction memory allows our CPu to execute a program autonomously
Instruction is a wire (not reg), since we use continuous assigment 
to output the instructions stored at the supplied address
Instruction memory doesn't require a clock input since the contents follow a clock
Adding a clock would just create double waiting
*/

module instruction_memory(
    input wire [31:0] address,
    output wire [31:0] instruction
);
    //creating the memory (an array)
    reg [31:0] memory [0:255];//array with 256 elements and each element containing 32 bits (the instructions)
    assign instruction = memory[address >> 2];//>> does a logical right shift by 2, which is integer division by 4 (our program counter increments in 4s)

    //loading the program
    initial begin
        $readmemh("programs/program.hex", memory);
    end
endmodule

/*
PC address: 0, 4, 8, 12 ...
Memory element: 0, 1, 2, 3... 
This shows why we need the right shift by 2 (divide by 4)
*/