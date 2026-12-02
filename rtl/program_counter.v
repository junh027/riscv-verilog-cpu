module program_counter (
    input wire clk, //1 bit port determining program counter update timing
    input wire reset, //1 bit port returning the program counter (PC) to address 0
    input wire [31:0] pc_next,//32 bit port providing next instruction address
    output reg [31:0] pc_current//32 bit port storing the current instruction address
);

    always @(posedge clk) begin
        if (reset)
            pc_current <= 32'd0;
        else
            pc_current <= pc_next;
    end
    
endmodule
