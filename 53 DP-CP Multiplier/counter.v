module counter(c_out,in_1,ldc,dcrc,clk);
	input [15:0] in_1;
	input dcrc,ldc,clk;
	output reg [15:0]  c_out;
	
	always@(posedge clk)
	begin
		if(ldc)
			c_out<=in_1;
		else if(dcrc)
			c_out<=c_out-1;
		end
endmodule
	