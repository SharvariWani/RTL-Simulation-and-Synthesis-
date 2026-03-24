module ring_counter_tb;
    reg clk;
    reg rst;
    wire [7:0] q;

    ring_counter_8bit uut (
        .clk(clk),
        .rst(rst),
        .q(q)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;   
    end

    initial begin
        $monitor("Time=%0t | rst=%b | q=%b", $time, rst, q);

        rst = 1;
        #12;
        rst = 0;
        #100;

        rst = 1;
        #10;
        rst = 0;

        #50;
        $stop;
    end

endmodule
