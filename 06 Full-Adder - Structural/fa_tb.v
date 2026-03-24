module fa_tb;

	reg A, B, Cin;
	wire SUM, CARRY;

	full_adder_structural dut (.A(A), .B(B), .Cin(Cin), .Sum(SUM), .Cout(CARRY));

	initial begin

		#10 A=0; B=0; Cin=0;
		#10 A=0; B=0; Cin=1;
		#10 A=0; B=1; Cin=0;
		#10 A=0; B=1; Cin=1;
		#10 A=1; B=0; Cin=0;
		#10 A=1; B=0; Cin=1;
		#10 A=1; B=1; Cin=0;
		#10 A=1; B=1; Cin=1;
		#10;
end

endmodule
