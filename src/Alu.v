module alu(
    input [3:0] a,
    input [3:0] b,
    input c,
    input [3:0] opcode,
    output reg [7:0] result,
    output reg carry_borrow
);

wire [3:0] sum, diff;
wire [3:0] and1, or1, xor1, not1;
wire [3:0] ls, rs;
wire carry, borrow;
wire [7:0] mul;

// Module instantiations

rc d0 (a, b, c, sum, carry);
fs d1 (a, b, c, diff, borrow);

and_result d2 (a, b, and1);
or_result d3(a, b, or1);
xor_result d4(a, b, xor1);
not_result d5(a, not1);

left_shift d6(a, ls);
right_shift d7(a, rs);

multiplier d8(a, b, mul);


// Opcode selection

always @(*) begin

    case(opcode)

        4'b0000: begin
            result = {4'b0000, sum};
            carry_borrow = carry;
        end

        4'b0001: begin
            result = {4'b0000, diff};
            carry_borrow = borrow;
        end

        4'b0010: begin
            result = {4'b0000, and1};
            carry_borrow = 0;
        end

        4'b0011: begin
            result = {4'b0000, or1};
            carry_borrow = 0;
        end

        4'b0100: begin
            result = {4'b0000, xor1};
            carry_borrow = 0;
        end

        4'b0101: begin
            result = {4'b0000, not1};
            carry_borrow = 0;
        end

        4'b0110: begin
            result = {4'b0000, ls};
            carry_borrow = 0;
        end

        4'b0111: begin
            result = {4'b0000, rs};
            carry_borrow = 0;
        end

        4'b1000: begin
            result = mul;
            carry_borrow = 0;
        end

        default: begin
            result = 8'b00000000;
            carry_borrow = 0;
        end

    endcase
end

endmodule
