CODE FOR OPERATIONS:
RIPPLE CARRY ADDER:-
module rc(
    input [3:0] a, b,
    input c,
    output reg [3:0] sum,
    output reg carry
);

reg w1, w2, w3;

always @(*) begin
    sum[0] = a[0] ^ b[0] ^ c;
    w1 = (a[0]&b[0]) | (a[0]&c) | (b[0]&c);

    sum[1] = a[1] ^ b[1] ^ w1;
    w2 = (a[1]&b[1]) | (a[1]&w1) | (b[1]&w1);

    sum[2] = a[2] ^ b[2] ^ w2;
    w3 = (a[2]&b[2]) | (a[2]&w2) | (b[2]&w2);

    sum[3] = a[3] ^ b[3] ^ w3;
    carry = (a[3]&b[3]) | (a[3]&w3) | (b[3]&w3);
end

endmodule

FULL SUBTRACTOR:
module fs(
    input [3:0] a, b,
    input c,
    output reg [3:0] diff,
    output reg borrow
);

reg w1, w2, w3;

always @(*) begin
    diff[0] = a[0] ^ b[0] ^ c;
    w1 = (~a[0]&b[0]) | (~(a[0]^b[0])&c);

    diff[1] = a[1] ^ b[1] ^ w1;
    w2 = (~a[1]&b[1]) | (~(a[1]^b[1])&w1);

    diff[2] = a[2] ^ b[2] ^ w2;
    w3 = (~a[2]&b[2]) | (~(a[2]^b[2])&w2);

    diff[3] = a[3] ^ b[3] ^ w3;
    borrow = (~a[3]&b[3]) | (~(a[3]^b[3])&w3);
end

endmodule

AND GATE:-
module and_result(
    input [3:0] a, b,
    output [3:0] and1
);

assign and1 = a & b;

endmodule

OR GATE:-
module or_result(
    input [3:0] a, b,
    output [3:0] or1
);

assign or1 = a | b;

endmodule

XOR GATE :-
module xor_result(
    input [3:0] a, b,
    output [3:0] xor1
);

assign xor1 = a ^ b;

endmodule

NOT GATE:-
module not_result(
    input [3:0] a,
    output [3:0] not1
);

assign not1 = ~a;

endmodule

LEFT SHIFT:-
module left_shift(
    input [3:0] a,
    output [3:0] ls
);

assign ls = a << 1;

endmodule

RIGHT SHIFT:-
module right_shift(
    input [3:0] a,
    output [3:0] rs
);

assign rs = a >> 1;

endmodule

MULTIPLIER:-
module multiplier(
    input [3:0] a, b,
    output [7:0] mul
);

assign mul = a * b;

endmodule
