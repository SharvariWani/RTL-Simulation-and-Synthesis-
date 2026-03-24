module tb_jk_ff;
  reg clk, J, K;
  wire Q;

  jk_ff uut (.clk(clk),.J(J),.K(K),.Q(Q));

  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    J = 0; K = 0;   #10;
    J = 0; K = 0;   #10;
    J = 0; K = 1;   #10;
    J = 1; K = 0;   #10;
    J = 1; K = 1;   #10;
    J = 1; K = 1;   #20;
    J = 0; K = 0;   #10;
  end
endmodule
