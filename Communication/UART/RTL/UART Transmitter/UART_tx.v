module UART_tx (
    input i_clk ,
    input reset ,
    input bd_tick ,
    input tx_strt ,
    input [7:0] i_data ,
    output tx ,
    output busy
);

localparam IDLE = 4'hF ,
           START = 4'h0 ,
           DATA = 4'h8 ,
           STOP = 4'h9 ;

reg [3:0] state ;
reg [8:0] data ;

always @(posedge i_clk) begin
    if(reset) begin
        state <= IDLE ;
        data <= 9'b111111111 ;
    end
    else if(tx_strt && (state == IDLE && bd_tick)) begin
        state <= START ;
        data <= {i_data ,1'b0} ;
    end
    else if(bd_tick) begin
        if(state < STOP) begin
            state <= state + 1'b1 ;
            data <= {1'b1 ,data[8:1]} ;
        end
        else if(state == STOP) begin
        state <= IDLE ;
    end
    end
end

assign tx = data[0] ;
assign busy = (state != IDLE) ;

endmodule