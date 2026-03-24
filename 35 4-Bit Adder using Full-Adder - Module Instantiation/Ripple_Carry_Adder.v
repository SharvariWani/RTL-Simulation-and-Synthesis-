module Ripple_Carry_Adder(A,B,cin,cout,SUM);
 input [3:0] A,B;
 input cin;
 output [3:0] SUM;
 output cout;
 wire c0,c1,c2;
 
 FullAdder u1(A[0],B[0],cin,SUM[0],c0);
 FullAdder u2(A[1],B[1],c0,SUM[1],c1); 
 FullAdder u3(A[2],B[2],c1,SUM[2],c2); 
 FullAdder u4(A[3],B[3],c2,SUM[3],cout);

endmodule
 
module FullAdder(a,b,c,sum,carry);
 input a,b,c;
 output sum, carry;
 assign sum = a^b^c;
 assign carry =(a&b)|(b&c)|(a&c);
endmodule
 
 