module tb_ALU;
    reg  [7:0] A, B;
    reg  [2:0] op;
    wire [7:0] Y;

    ALU uut (A, B, op, Y);

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, tb_ALU);

        $monitor("Time=%0t | A=%d B=%d op=%b Y=%d", 
                  $time, A, B, op, Y);
        A = $random;  
        B = $random;

        op = 3'b000; #10;   // Add
        op = 3'b001; #10;   // Sub
        op = 3'b010; #10;   // AND
        op = 3'b011; #10;   // OR
        op = 3'b100; #10;   // XOR
        op = 3'b101; #10;   // NOR
        op = 3'b110; #10;   // Left shift
        op = 3'b111; #10;   // Right shift

        $display("Simulation Finished at time %0t", $time);

        $finish;
    end
endmodule
