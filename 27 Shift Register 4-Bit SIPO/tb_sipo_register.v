module tb_sipo_register;
  reg clk, reset, serial_in;
  wire [3:0] parallel_out;

  sipo_register uut (
    .clk(clk),
    .reset(reset),
    .serial_in(serial_in),
    .parallel_out(parallel_out)
  );

  always #5 clk = ~clk;

  initial begin
    clk = 0; reset = 1; serial_in = 0; #10;
    reset = 0;
    serial_in = 1; #10;
    serial_in = 0; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;
    serial_in = 0; #30;
  end
endmodule
