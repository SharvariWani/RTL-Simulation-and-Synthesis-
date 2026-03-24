module half_adder(input A, B, output Sum, Carry);
    xor (Sum, A, B);
    and (Carry, A, B);
endmodule

module full_adder_structural(input A, B, Cin, output Sum, Cout);

	wire s1, c1, c2;

	half_adder HA1(A, B, s1, c1);
	half_adder HA2(s1, Cin, Sum, c2);
	or (Cout, c1, c2);

endmodule
