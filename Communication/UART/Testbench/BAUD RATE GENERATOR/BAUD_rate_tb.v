`timescale 1ns/1ps

module BAUD_rate_tb;

reg clk;
reg reset;
input bd_clk;

BAUD_rate dut(
    .i_clk(clk),
    .reset(reset),
    .bd_clk(bd_clk)
);

initial clk = 1'b0 ;
always #1 clk = ~clk ;

initial begin
        $dumpfile("wave.vcd");   // output file name
        $dumpvars(0, BAUD_rate_tb);        // 0 = all levels below tb
    end

initial begin
    reset = 1 ;
    #5 ;
    reset = 0 ;
    #9999 ;
    reset = 1 ;
    #5 ;
    reset = 0 ;
    #9999 ;
    $finish ;
end

endmodule