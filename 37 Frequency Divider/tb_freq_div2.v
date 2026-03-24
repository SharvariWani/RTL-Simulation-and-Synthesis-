module tb_freq_div2;
    reg clk, reset;
    wire clk_out;

    freq_div2 DUT(clk, reset, clk_out);

    initial begin
        clk = 0;
        forever #5 clk = ~clk;   
    end

    initial begin
        $dumpfile("freq_div2.vcd");
        $dumpvars(0, tb_freq_div2);

        reset = 1; #10; reset = 0;

        #100;
        reset = 1; #10; reset = 0;

        #200;
        $finish;
    end

endmodule
