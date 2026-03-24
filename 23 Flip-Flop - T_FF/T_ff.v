module T_ff(t,q,clk);
	input t,clk;
	output reg q;
	
	always @(posedge clk)
	begin
		q<=~t;
	end
endmodule
		