module data_path(eq_z,lda,ldb,ldc,clra,dcrc,data_in,clk,ans);
	input [15:0] data_in;
	input clk,lda,ldb,ldc,clra,dcrc;
	output eq_z;
	output [15:0] ans;
	wire [15:0]x,y,z,c_out,bus;

	assign bus = data_in;
	
	pipob b(x,bus,ldb,clk);

	pipoa a(y,z,lda,clra,clk,ans);
	
	counter c(c_out,bus,ldc,dcrc,clk);

	adder add(z,x,y);
		
	comparator comp(eq_z,c_out);

endmodule