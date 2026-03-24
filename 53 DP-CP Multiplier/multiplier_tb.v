`timescale 1ns/1ps

module multiplier_tb;
  reg clk, rst, start;
  reg [15:0] data_in;
  wire done;
  wire [15:0] ans;

  // Instantiate the final multiplier module
  final uut (
    .clk(clk),
    .data_in(data_in),
    .rst(rst),
    .start(start),
    .done(done),
    .ans(ans)
  );

  // Clock generation: 10ns period
  always #5 clk = ~clk;

  initial begin
    // Initialize signals
    clk = 0;
    rst = 0;
    start = 0;
    data_in = 16'd0;

    // Apply reset
    #10 rst = 1;
    #10 rst = 0;
    #10 rst = 1;

    // Apply input data (example)
    data_in = 16'd5;
	 // You can modify this as required
	 
	 #20 data_in = 16'd20;

    // Start the operation
    #10 start = 1;
    #10 start = 0;

    // Wait for operation to complete
    wait(done == 1);

    // Display final answer
    $display("Simulation completed at time %0t", $time);
    $display("Input = %d  -->  Result (ans) = %d", data_in, ans);

    #20 $stop;
  end
endmodule
