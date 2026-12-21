module ALU #(
    parameter WIDTH = 8, //input width

    //opcodes for alu
    parameter ADD = 4'h0, //Addition
    parameter SUB = 4'h1, //Subtraction
    parameter AND = 4'h2, //Logical and
    parameter OR = 4'h3, //Logical or
    parameter XOR = 4'h4, //Logical xor
    parameter NOT = 4'h5, //Logical not
    parameter SLL = 4'h6, //Logical shift left,shift left and add zero to the rightmost bit
    parameter SRL = 4'h7, //Logical shift right,shift right and add zero to the leftmost bit
    parameter SRA = 4'h8, //Shift right arithmatic,shift right but without changing the sign bit
    parameter SLT = 4'h9, // Less than,signed
    parameter SLTU = 4'hA, //Less than,not signed
    parameter ROL = 4'hB, //Rotate left,leftmost bit goes to the rightmost bit and the other bits shift left
    parameter ROR = 4'hC //Rotate right, vice versa of ROL
    
)(
    //input wires
    input [WIDTH-1:0] a,
    input [WIDTH-1:0] b,
    input [3:0] op,
    //output register
    output reg [WIDTH-1:0] y,
    //flags for the alu
    output zero,
    output reg carry, 
    output negative,
    output reg overflow
);
    always @(*) begin
        case(op) 

            AND: y = a&b;
            OR:  y = a|b;
            XOR: y = a^b;
            NOT: y = ~a;
            SLL: begin 
                carry = 0 ; 
                {carry,y} = {a,1'b0}; 
            end
            SRL: begin 
                carry = 0 ; 
                {y,carry} = {1'b0,a}; 
            end
            SRA: begin 
                carry = 0 ; 
                {y,carry} = {a[WIDTH-1],a};
            end
            SLT: y = $signed(a) < $signed(b) ;
            SLTU:y = a < b ; 
            ROR: y = {a[0],a[WIDTH-1:1]};
            ROL: y = {a[WIDTH-2:0],a[WIDTH-1]};
            ADD: begin
                carry = 0;
                overflow = 0;
                {carry,y} = a+b;
                overflow = ((a[WIDTH-1] == b[WIDTH-1])&&(a[WIDTH-1] != y[WIDTH-1]));
            end
            SUB: begin
                carry = 0;
                overflow = 0;
                y = a-b;
                overflow = ((a[WIDTH-1] == b[WIDTH-1])&&(a[WIDTH-1] != y[WIDTH-1]));
            end

        endcase
    end

    //some flags dont need to be modified in an always block,so wire is fine for them
    assign zero = (y == 8'b0);
    assign negative = (y[WIDTH-1] == 1);
    
endmodule
