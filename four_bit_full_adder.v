module four_bit_full_adder(a,b,cin,sum,cout);
input[3:0] a,b;
input cin;
output[3:0] sum;
output cout;

four_bit_full_adder_scratch fa0(a[0],b[0],cin,sum[0],c0);
four_bit_full_adder_scratch fa1(a[1],b[1],c0,sum[1],c1);
four_bit_full_adder_scratch fa2(a[2],b[2],c1,sum[2],c2);
four_bit_full_adder_scratch fa3(a[3],b[3],c2,sum[3],cout);

endmodule