module control_path(
  output reg done, lda, ldb, ldc, clra, dcrc,
  input eq_z, start, rst, clk
);
  reg [2:0] y, Y;
  
  parameter s0 = 3'b000,
            s1 = 3'b001,
            s2 = 3'b010,
            s3 = 3'b011,
            s4 = 3'b100;

  // ---------- Next State & Output Logic ----------
  always @(*) begin
    // Default values to avoid latches
    lda = 0;
    ldb = 0;
    ldc = 0;
    clra = 0;
    dcrc = 0;
    done = 0;
    Y = s0;  // default next state

    case (y)
      // --- Idle State ---
      s0: begin
        if (start)
          Y = s1;
        else
          Y = s0;
      end

      // --- Load Multiplier (B) ---
      s1: begin
        ldb = 1;
        Y = s2;
      end

      // --- Load Multiplicand / Clear Accumulator ---
      s2: begin
        lda = 1;
		  ldc = 1;
        clra = 1;
        Y = s3;
      end

      // --- Multiply-Add Loop ---
      s3: begin
        lda = 1;
        ldc = 0;
        dcrc = 1;
        if (eq_z)
          Y = s4;  // all bits processed → done
        else
          Y = s3;  // repeat the loop
      end

      // --- Done State ---
      s4: begin
        done = 1;
		  dcrc = 0;
        Y = s0;  // reset FSM after done
      end
    endcase
  end

  // ---------- State Register ----------
  always @(posedge clk or negedge rst) begin
    if (!rst)
      y <= s0;
    else
      y <= Y;
  end
endmodule
