module comparator(eq_z,c_out); 
	input [15:0] c_out;
	output eq_z;
	
	assign eq_z=(c_out==0);
	
endmodule