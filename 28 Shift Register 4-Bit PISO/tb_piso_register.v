module tb_piso_register;
  reg clk, reset, load;
  reg [3:0] parallel_in;
  wire serial_out;

  piso_register dut (.clk(clk),.reset(reset),.load(load),.parallel_in(parallel_in),.serial_out(serial_out));

  always #5 clk = ~clk;

  initial begin
    clk = 0;
    reset = 1; load = 0; parallel_in = 4'b0000; #10;
    reset = 0;
    load = 1; parallel_in = 4'b1011; #10;
    load = 0;                     
    #50;
  end
endmodule
