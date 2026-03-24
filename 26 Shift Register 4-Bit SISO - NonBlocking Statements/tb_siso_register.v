module tb_siso_register;
  reg clk, reset, serial_in;
  wire serial_out;

  siso_register_shift uut (
    .clk(clk),
    .reset(reset),
    .serial_in(serial_in),
    .serial_out(serial_out)
  );

  always #5 clk = ~clk;

  initial begin
    clk = 0;
    reset = 1; serial_in = 0; #10; 
    reset = 0;
    serial_in = 1; #10;
    serial_in = 0; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;
    serial_in = 0; #40;
  end
endmodule
