module sram(clk,cs,write_en,out_en,address,din,dout);
	input clk,cs,write_en,out_en;   //chip select
	input [4:0] address;
	input [7:0] din;
	output reg [7:0]dout;
	
	reg [7:0] memory[31:0];
	
	always @(posedge clk) begin
		if(cs && write_en)  begin
				memory[address] <= din;
		end
	end
	
	always @(*) begin
		if (cs && out_en) begin
				dout <=memory[address];
		end
		else
			dout = 8'b0;
	end
endmodule