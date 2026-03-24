module Ripple_Carry_Adder_tb;

  reg [3:0] X, Y;
  reg Cin;
  wire [3:0] Sum;
  wire Cout;

  Ripple_Carry_Adder dut(.A(X),.B(Y),.cin(Cin),.SUM(Sum),.cout(Cout));
  initial begin
    X = 4'b0000;
    Y = 4'b0000;
    Cin = 1'b0;

    #10 X = 4'b0011; Y = 4'b001; Cin = 1'b0; 
    #10 X = 4'b0101; Y = 4'b010; Cin = 1'b0; 
    #10 X = 4'b1101; Y = 4'b001; Cin = 1'b0; 
    #10 X = 4'b1111; Y = 4'b111; Cin = 1'b1; 
    #10 X = 4'b0000; Y = 4'b000; Cin = 1'b1; 
  end
endmodule