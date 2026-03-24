module tb_up_counter_8bit;
    reg clk, reset;
    wire [7:0] count;

    up_counter_8bit DUT(clk, reset, count);

    initial begin
        clk = 0;
        forever #5 clk = ~clk;   
    end

    initial begin
        $dumpfile("up_counter_8bit.vcd");
        $dumpvars(0, tb_up_counter_8bit);

        reset = 1;   #10;     
        reset = 0;   #50;

        reset = 1;   #10;
        reset = 0;   #50;

        #100;

        $display("Simulation completed at time %0t", $time);
        $finish;
    end

endmodule
