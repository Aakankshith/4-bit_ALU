module alu_tb();

reg [3:0]a;
reg [3:0]b;
reg c;
reg [3:0]opcode;
wire [7:0]result;
wire carry_borrow;

alu cba( a, b, c, opcode, result, carry_borrow);

initial

begin 

$monitor("time=%0t | a=%b | b=%b | c=%b | opcode=%b | result=%b | carry_borrow=%b", $time, a,b,c,opcode,result,carry_borrow);


a=4'b0000; b=4'b0000; c=0; opcode=4'b0000;
#10;

a=4'b0100; b=4'b0001; c=1; opcode=4'b0000;
#10;

a=4'b0001; b=4'b0001; c=1; opcode=4'b0000;
#10;

a=4'b0000; b=4'b0000; c=0; opcode=4'b0001;
#10;

a=4'b1000; b=4'b0100; c=0; opcode=4'b0001;
#10;

a=4'b0010; b=4'b1000; c=1; opcode=4'b0010;
#10;

a=4'b0110; b=4'b0100; c=0; opcode=4'b0010;
#10;

a=4'b0010; b=4'b1000; c=0; opcode=4'b0011;
#10;

a=4'b1010; b=4'b1000; c=1; opcode=4'b0011;
#10;

a=4'b0010; b=4'b1000; c=1; opcode=4'b0100;
#10;

a=4'b0110; b=4'b1001; c=0; opcode=4'b0100;
#10;

a=4'b0010; b=4'b1010; c=1; opcode=4'b0101;
#10;

a=4'b0000; b=4'b1000; c=0; opcode=4'b0101;
#10;

a=4'b0010; b=4'b1000; c=0; opcode=4'b0110;
#10;

a=4'b0010; b=4'b1100; c=1; opcode=4'b0111;
#10;

a=4'b0110; b=4'b1010; c=0; opcode=4'b1000;
#10;

a=4'b0010; b=4'b1110; c=1; opcode=4'b1001;
#10;


repeat (20) begin

a=$random;
b=$random;
c=$random;
opcode=$random;

#10;
end

$finish;
end

endmodule
