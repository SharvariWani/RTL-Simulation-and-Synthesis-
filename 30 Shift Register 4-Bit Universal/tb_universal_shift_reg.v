module tb_universal_shift_reg;
reg clk, reset;
reg [1:0] mode;
reg [3:0] par_in;
reg serial_in_left, serial_in_right;
wire [3:0] q;

universal_shift_reg dut (.clk(clk),.reset(reset),.mode(mode),.par_in(par_in),
    .serial_in_left(serial_in_left),
    .serial_in_right(serial_in_right),
    .q(q)
);

always #5 clk = ~clk;

initial begin
    clk = 0; reset = 1; mode = 2'b00; par_in = 4'b0000;
    serial_in_left = 0; serial_in_right = 0;
    #10 reset = 0;
    par_in = 4'b1010;       mode = 2'b11; #10;
                            mode = 2'b00; #10;
    serial_in_left = 1'b1;  mode = 2'b01; #10;
    serial_in_right = 1'b0; mode = 2'b10; #10;
    par_in = 4'b1111;       mode = 2'b11; #10;

    $stop;
end
endmodule
