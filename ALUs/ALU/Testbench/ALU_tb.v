`timescale 1ns/1ps;

module ALU_tb ;

parameter WIDTH = 8;
reg [WIDTH-1:0] a;
reg [WIDTH-1:0] b;
reg [3:0] op;
wire [WIDTH-1:0] y;
wire zero;
wire negative;
wire overflow;
wire carry;

parameter ADD = 4'h0;
parameter SUB = 4'h1;
parameter AND = 4'h2;
parameter OR = 4'h3; 
parameter XOR = 4'h4; 
parameter NOT = 4'h5;
parameter SLL = 4'h6; 
parameter SRL = 4'h7; 
parameter SRA = 4'h8; 
parameter SLT = 4'h9; 
parameter SLTU = 4'hA; 
parameter ROL = 4'hB; 
parameter ROR = 4'hC; 

ALU #(
    .WIDTH(WIDTH)
) DUT (
    .a(a),
    .b(b),
    .op(op),
    .y(y),
    .zero(zero),
    .negative(negative),
    .overflow(overflow),
    .carry(carry)
);

task check;

input [WIDTH-1:0] a_in;
input [WIDTH-1:0] b_in;
input [3:0] op_in;
input [WIDTH-1:0] x_y;
input [3:0] x_znvc;

begin

a = a_in;
b = b_in;
op = op_in;

#1;

if(y !== x_y) begin
    $fatal(1,"!!This output was not expected!!\ny = %h || xy = %h",y,x_y);
end

if({zero,negative,overflow,carry} !== x_znvc) begin
    $fatal(1,"!!These flags were not expected!!\nz = %b|n = %b|v = %b|c = %b || xz = %b|xn = %b|xv = %b|xc = %b",zero,negative,overflow,carry,x_znvc[3],x_znvc[2],x_znvc[1],x_znvc[0]);
end

$display("Check test passed for \n->INPUT : a = %h | b = %h | op = %h \n->OUTPUT : y = %h|z = %b|n = %b|v = %b|c = %b",a,b,op,y,zero,negative,overflow,carry);

end
endtask

initial begin
    $dumpfile("ALU.vcd");    
    $dumpvars(0, ALU_tb);       

    check(8'h08,8'h08,ADD,8'h10,4'b0000);

    $display("ALL TEST CLEARED");
    $finish;
end

endmodule