module fifo_8bit(
    input Clk,Rst,Write,Read,
    input [7:0] DataIn,
    output reg [7:0] DataOut,
    output FULL,EMPTY
);

    reg [7:0] FIFO [7:0];
    reg [2:0] readCounter, writeCounter;
    reg [3:0] Count;

    assign EMPTY = (Count == 0);
    assign FULL  = (Count == 8);

    always @(posedge Clk or negedge Rst) begin
        if (!Rst) begin
            readCounter  <= 0;
            writeCounter <= 0;
            Count <= 0;
            DataOut <= 0;
        end 
        else begin
            if (Read && !EMPTY) begin
                DataOut <= FIFO[readCounter];
                readCounter <= readCounter + 1;
                Count <= Count - 1;
            end

            if (Write && !FULL) begin
                FIFO[writeCounter] <= DataIn;
                writeCounter <= writeCounter + 1;
                Count <= Count + 1;
            end
        end
    end
endmodule
