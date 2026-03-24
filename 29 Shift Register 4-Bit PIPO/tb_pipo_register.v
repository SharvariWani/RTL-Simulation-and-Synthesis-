module tb_pipo_register;
  reg clk, reset, load;
  reg [3:0] parallel_in;
  wire [3:0] parallel_out;

  pipo_register uut (.clk(clk),.reset(reset),.load(load),.parallel_in(parallel_in),.parallel_out(parallel_out));

  always #5 clk = ~clk;

  initial begin
    clk = 0; reset = 1; 
	 load = 0; parallel_in = 4'b0000; #10;
    reset = 0;
    load = 1; parallel_in = 4'b1011; #10;
    load = 0; #10;
    load = 1; parallel_in = 4'b1101; #10;
    load = 0; #10;    
    $finish;
  end
endmodule
