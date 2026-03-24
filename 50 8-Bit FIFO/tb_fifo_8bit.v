module tb_fifo_8bit();
    reg Clk, Rst, Write, Read;
    reg [7:0] DataIn;
    wire [7:0] DataOut;
    wire FULL, EMPTY;

    fifo_8bit uut (.Clk(Clk),.Rst(Rst),.Write(Write),.Read(Read),.DataIn(DataIn),.DataOut(DataOut),.FULL(FULL),.EMPTY(EMPTY));

    initial begin
        Clk = 0;
        forever #5 Clk = ~Clk;   
    end

    initial begin
        // Initial values
        Rst = 0;
        Write = 0;
        Read = 0;
        DataIn = 8'h00;

        // Apply reset
        #12 Rst = 1;

        // WRITE 4 VALUES
        #10 Write = 1; DataIn = 8'h11;
        #10 DataIn = 8'h22;
        #10 DataIn = 8'h33;
        #10 DataIn = 8'h44;

        #10 Write = 0;

        // READ 2 VALUES
        #10 Read = 1;
        #20 Read = 0;

        // WRITE 3 MORE VALUES
        #10 Write = 1; DataIn = 8'h55;
        #10 DataIn = 8'h66;
        #10 DataIn = 8'h77;
        #10 Write = 0;

        // Read All Values
        #10 Read = 1;
        #80 Read = 0;

        #20 $finish;
    end

    initial begin
        $monitor("Time=%0t | Write=%b Read=%b | Din=%h Dout=%h | FULL=%b EMPTY=%b | w_ptr=%d r_ptr=%d count=%d",
                 $time, Write, Read, DataIn, DataOut, FULL, EMPTY,
                 uut.writeCounter, uut.readCounter, uut.Count);
    end

endmodule
