module tb_full_adder;

    reg a, b, cin;
    wire sum, cout;

    full_adder_structural DUT(a, b, cin, sum, cout);

    initial begin
        $dumpfile("fa_wave.vcd");
        $dumpvars(0, tb_full_adder);

        $display(" A B Cin | Sum Cout");

        a=0; b=0; cin=0; #10;
        a=0; b=0; cin=1; #10;
        a=0; b=1; cin=0; #10;
        a=0; b=1; cin=1; #10;
        a=1; b=0; cin=0; #10;
        a=1; b=0; cin=1; #10;
        a=1; b=1; cin=0; #10;
        a=1; b=1; cin=1; #10;

        $display("Simulation complete at time %0t", $time);
        $finish;
    end

endmodule
