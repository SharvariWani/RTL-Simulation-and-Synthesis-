module up_down_counter_tb;
    reg clk;
    reg rst;
    reg up_down;
    wire [7:0] count;

    up_down_counter_8bit uut (
        .clk(clk),
        .rst(rst),
        .up_down(up_down),
        .count(count)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | rst=%b | up_down=%b | count=%d", 
                 $time, rst, up_down, count);

        rst = 1;
        up_down = 1;   
        #12;
        rst = 0;

        up_down = 1;
        #80;

        up_down = 0;
        #80;

        rst = 1;
        #10;
        rst = 0;

        up_down = 1;
        #50;

        $stop;
    end

endmodule
