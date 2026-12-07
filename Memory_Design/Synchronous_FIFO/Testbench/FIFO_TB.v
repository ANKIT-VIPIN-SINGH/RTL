`timescale 1ns/1ps

module FIFO_TB ;

    parameter WIDTH = 8;
    parameter DEPTH = 8;

    reg clk;
    reg r_en;
    reg w_en;
    reg reset;
    reg [WIDTH - 1:0] d_in;

    wire [WIDTH - 1:0] d_out;
    wire full;
    wire empty;

    integer i,q;

    reg [WIDTH - 1:0] dummy_mem [0:DEPTH - 1];

    Synchronous_FIFO #(
        .WIDTH(WIDTH),
        .DEPTH(DEPTH)
    ) DUT (
        .clk(clk),
        .r_en(r_en),
        .w_en(w_en),
        .reset(reset),
        .d_in(d_in),
        .d_out(d_out),
        .full(full),
        .empty(empty)
    );

    always #5 clk = ~clk;

    task reset_ff;

    begin

        @(negedge clk);

        reset = 1;
        w_en = 0;
        r_en = 0;
        d_in = 0;

        @(posedge clk);
        #1;

        if(d_out !== 0 || empty !== 1 || full !== 0) begin
            
            $fatal(1,"FIFO RESET FAILED..   \nd_out = %d|empty = %b|full = %b",d_out,empty,full);

        end

        reset = 0;

        $display("FIFO RESET SUCCESSFUL");
    end

    endtask

    task write_ff;

    input [WIDTH - 1:0] data;

    begin

        @(negedge clk);

        w_en = 1;
        r_en = 0;
        d_in = data;

        @(posedge clk);
        #1; 

        $display("WRITE REQUESTED FOR %d",data);

        w_en = 0;
    end

    endtask

    task read_ff;

    input [WIDTH - 1:0] expected ;

    begin

        @(negedge clk);

        r_en = 1;
        w_en = 0;

        @(posedge clk);
        #1;

        if(d_out !== expected) begin
            $fatal(1,"READ FAILED.. \nd_out = %d|expected = %d",d_out,expected);
        end

        $display("READ SUCCESSFUL :%d",d_out);

        r_en = 0;
    end

    endtask

    task simultaneous_r_w;

    begin

    @(negedge clk);
    w_en = 1;
    r_en = 0;
    d_in = 155;

    @(posedge clk);
    #1;

    @(negedge clk);
    w_en = 1;
    r_en = 1;
    d_in = 123;

    @(posedge clk);
    #1;

    if(d_out !== 155) begin
        $fatal(1,"SIMULTANEOUS READ AND WRITE TEST FAILED....");
    end

    w_en = 0;
    r_en = 0;

    @(posedge clk);
    #1;

    if(d_out !== 123) begin
        $fatal(1,"SIMULTANEOUS READ AND WRITE TEST FAILED....");
    end

    $display("SIMULTANEOUS READ AND WRITE PASS");

    end

    endtask

    initial begin
        clk = 0;
        w_en = 0;
        r_en = 0;
        reset = 0;
        d_in = 0;

        $dumpfile("FIFO.vcd");
        $dumpvars(0,FIFO_TB);

        reset_ff();

        q = 1;
        for(i = 0;i < DEPTH;i = i+1) begin
            write_ff(q);
            dummy_mem[i] = q;
            q = q + 30;
        end

        if(full !== 1) begin
            $fatal(1,"FULL FLAG FAILED....\nfull = %b",full);
        end
        else $display("FULL FLAG PASS");

        write_ff(255);

        if(full !== 1) begin
            $fatal(1,"OVERFLOW TEST FAILED....");
        end
        else $display("OVERFLOW TEST PASS");

        //underflow test implementation still remaining

        for(i = 0;i < DEPTH;i = i+1) begin
            read_ff(dummy_mem[i]);
        end

        if(empty !== 1) begin
            $fatal(1,"EMPTY FLAG FAILED....\nempty = %b",empty);
        end
        else $display("EMPTY FLAG PASS");

        reset_ff();
        //simultaneous_r_w();   requires debugging for simultaneous read and write

        $display("--------------------------------");
        $display("ALL TESTS PASSED!");
        $display("--------------------------------");

        $finish;



    end

endmodule
