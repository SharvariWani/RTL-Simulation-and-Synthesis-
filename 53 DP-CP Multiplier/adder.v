module adder(out_z,in_x,in_y);
	input [15:0] in_x,in_y;
	//input clk;
	output reg [15:0] out_z;
	
	always@(*)
	begin
		out_z =in_x+in_y;
	end
endmodule