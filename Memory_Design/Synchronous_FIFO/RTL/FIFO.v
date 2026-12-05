module Synchronous_FIFO #(
    parameter DEPTH = 64,
    parameter WIDTH = 8
) (
    input clk,
    input w_en,
    input r_en,
    input reset,
    input [WIDTH - 1:0] d_in,
    output reg [WIDTH - 1:0] d_out,
    output full,
    output empty
);

    localparam LOG_DEPTH = $clog2(DEPTH);
    reg [LOG_DEPTH:0] w_pntr;
    reg [LOG_DEPTH:0] r_pntr; 

    reg [LOG_DEPTH - 1:0] memory [WIDTH -1:0];

    always @(posedge clk or posedge reset) begin
        if(reset) begin
            w_pntr <= 0;
        end
        else if(w_en && !full) begin
            memory[w_pntr] <= d_in;
            w_pntr <= w_pntr + 1;
        end
    end

    always @(posedge clk or posedge reset) begin
        if(reset) begin
            r_pntr <= 0;
        end
        else if(r_en && !empty) begin
            d_out <= memory[r_pntr];
            r_pntr <= r_pntr + 1;
        end
    end

    assign empty = (w_pntr == r_pntr);
    assign full = (w_pntr == {(~(r_pntr[LOG_DEPTH])),(r_pntr[LOG_DEPTH - 1:0])})


endmodule