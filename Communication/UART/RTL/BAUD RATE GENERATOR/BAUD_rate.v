module BAUD_rate #(
    parameter BUADRATE = 9600 ,
    parameter CLOCK_FREQUENCY = 50000000 
) (
    input i_clk ,
    input reset ,
    output bd_clk 
);

localparam NUM_CYCLES = CLOCK_FREQUENCY/(BUADRATE*16) ;
localparam CNTR_DPTH = $clog2(NUM_CYCLES) ;

reg [CNTR_DPTH - 1:0] counter ;

always @(posedge i_clk) begin
    
    if((reset) || (counter == NUM_CYCLES - 1)) begin
        counter <= 1'b0 ;
    end
    else if(counter < NUM_CYCLES) begin
        counter <= counter + 1'b1 ;
    end

end

assign bd_clk = (counter == NUM_CYCLES - 1) ;

endmodule