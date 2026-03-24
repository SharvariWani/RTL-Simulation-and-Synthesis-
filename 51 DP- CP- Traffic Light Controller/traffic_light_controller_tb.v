module traffic_light_controller_tb();
    reg clk, rst, x;
    wire [1:0] highway, country;

    traffic_light_controller dut(.clk(clk),.rst(rst),.x(x),.highway(highway),.country(country));
    initial begin
        clk = 0;
        forever #5 clk = ~clk;   
    end

    initial begin
        rst = 0;
        x   = 0;
        #20;

        rst = 1;         
        #20;

        x = 1;           
        #100;

        x = 0;          
        #150;

        x = 1;           
        #100;

        x = 0;           
        #200;

        $stop;
    end

endmodule
