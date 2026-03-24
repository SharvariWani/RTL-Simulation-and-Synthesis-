module gray_counter_8bit_tb;
    reg clk;
    reg rst;
    wire [7:0] gray;

    gray_counter_8bit uut (
        .clk(clk),
        .rst(rst),
        .gray(gray)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | rst=%b | gray=%b", 
                  $time, rst, gray);
        rst = 1;
        #12;
        rst = 0;
        #200;
        rst = 1;
        #10;
        rst = 0;
        #100;
        $stop;
    end

endmodule
