module four_bit_full_adder_scratch(a,b,cin,sum,carry);
input a,b,cin;
output sum,carry;
wire ha1sum,ha1carry,ha2carry;
xor(ha1sum,a,b);
and(ha1carry,a,b);
xor(sum,ha1sum,cin);
and(ha2carry,ha1sum,cin);
or(carry,ha1carry,ha2carry);
endmodule

