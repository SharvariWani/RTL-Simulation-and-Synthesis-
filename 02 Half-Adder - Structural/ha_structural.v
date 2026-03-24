module ha_structural(a,b,sum,carry);
 input a,b;
 output sum, carry;
 
 xor_gate u1 (a, b, sum);
 and_gate u2 (a, b, carry);
	
endmodule


module xor_gate (input x, y, output z);
    assign z = x ^ y;
endmodule

module and_gate (input x, y, output z);
    assign z = x & y;
endmodule

