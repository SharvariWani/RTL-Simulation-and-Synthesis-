module tb_dual_port_sram;
    reg clk;
    reg we_a;
    reg [4:0] addr_a;
    reg [7:0] din_a;
    wire [7:0] dout_a;

    reg we_b;
    reg [4:0] addr_b;
    reg [7:0] din_b;
    wire [7:0] dout_b;
	 
    dual_port_sram dut (.clk(clk),.we_a(we_a),.addr_a(addr_a),.din_a(din_a),.dout_a(dout_a),.we_b(we_b),.addr_b(addr_b),.din_b(din_b),.dout_b(dout_b));

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        // Initial values 
        we_a = 0; addr_a = 0; din_a = 0;
        we_b = 0; addr_b = 0; din_b = 0;
        #10;

        // Write using Port A
        we_a = 1; addr_a = 5; din_a = 8'hAA;
        #10;  // 1 clock

        we_a = 0;

        // Read using Port A
        #10;
        addr_a = 5;

        // Write using Port B
        we_b = 1; addr_b = 10; din_b = 8'h55;
        #10;

        we_b = 0;

        // Read using Port B
        #10;
        addr_b = 10;

        // Parallel independent read/write
        we_a = 1; addr_a = 3; din_a = 8'h11;
        we_b = 1; addr_b = 7; din_b = 8'h22;
        #10;

        we_a = 0;
        we_b = 0;

        #10;
        addr_a = 3;
        addr_b = 7;

        // Conflict: both write same address
        #10;
        we_a = 1; addr_a = 12; din_a = 8'h33;
        we_b = 1; addr_b = 12; din_b = 8'h44;
        #10;

        we_a = 0;
        we_b = 0;

        #10;
        addr_a = 12;
        addr_b = 12;

        #20;
        $finish;
    end

endmodule
