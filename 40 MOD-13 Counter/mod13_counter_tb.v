module mod13_counter_tb;
    reg clk;
    reg rst;
    wire [3:0] count;
	 
    mod13_counter uut (
        .clk(clk),
        .rst(rst),
        .count(count)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | rst=%b | count=%d", 
                  $time, rst, count);
        rst = 1;
        #12;
        rst = 0;
        #200;
        rst = 1;
        #10;
        rst = 0;
        #80;
        $stop;
    end

endmodule
