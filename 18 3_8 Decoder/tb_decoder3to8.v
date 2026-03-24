module tb_decoder3to8;
  reg [2:0] a;
  wire [7:0] y;

  decoder3to8 uut(a, y);

  initial begin
    a = 2'b000; #10;
    a = 2'b001; #10;
    a = 2'b010; #10;
    a = 2'b011; #10;
	 a = 2'b100; #10;
	 a = 2'b101; #10;
	 a = 2'b110; #10;
	 a = 2'b111; #10;
	 
  end
endmodule
