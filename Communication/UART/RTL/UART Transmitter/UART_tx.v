module UART_tx (
    input i_clk ,
    input reset ,
    input bd_tick ,
    input tx_strt ,
    input [7:0] i_data ,
    output tx ,
    output busy
);

localparam IDLE = 8'hFF ,
           START = 8'h00 ,
           DATA1 = 8'h01 ,
           DATA2 = 8'h02 ,
           DATA3 = 8'h03 ,
           DATA4 = 8'h04 ,
           DATA5 = 8'h05 ,
           DATA6 = 8'h06 ,
           DATA7 = 8'h07 ,
           DATA8 = 8'h08 ,
           STOP = 8'h09 ;

reg [7:0] state ;

always @(posedge bd_tick) begin
    if(reset) begin
        state <= IDLE ;
    end
    else if(tx_strt) begin
        state <= START ;
    end
    else if(state < STOP) begin
        state <= state + 1'b1 ;
    end
    else begin
        state <= IDLE ;
    end

end

reg [8:0] data ;


always @(posedge bd_tick) begin
    if(state == IDLE) begin
        data[0] <= 1'b1 ;
    end
    else if(state == START) begin
        data <= {i_data ,1'b0};
    end
    else if(state < STOP) begin
        data <= {1'b1 ,data[8:1]};
    end
    else if(state == STOP) begin
        data[0] <= 1'b1 ;
    end
end

assign busy = (state !== IDLE) ;
assign tx = data[0] ;

endmodule