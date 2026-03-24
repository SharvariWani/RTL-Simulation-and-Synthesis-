module fa_tb;
	reg A,B,C;
	wire SUM, CARRY;
	
	//FullAdder dut(a, b, c ,sum, carry);
	FullAdder dut(.a_in(A), .b_in(B), .c_in(C) ,.final_sum(SUM), .final_carry(CARRY));

	
	initial begin
		#10 A=1;B=0;C=1;
		#10 A=0;B=1;C=1;
		#10 A=0;B=0;C=1;
		#10 A=1;B=0;C=1;
		#10 A=1;B=1;C=1;
		#10;
		
	end
endmodule