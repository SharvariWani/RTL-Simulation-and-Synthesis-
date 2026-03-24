`timescale 1 ps / 1 ps
module freq_div_tb;
    reg clk_50Mhz=0;
    wire clk_1Mhz;
    
    // 50 MHz clock
    initial begin
        clk_50Mhz = 0;
        forever #10 clk_50Mhz = ~clk_50Mhz; 
    end

    pll_top dut (.clkin(clk_50Mhz), .clkout(clk_1Mhz));

    initial begin
        #200000;   
        $finish;
    end
endmodule
