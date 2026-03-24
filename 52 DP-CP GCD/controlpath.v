module controlpath(lda,ldb,sel1,sel2,sel_in,done,clk,lt,gt,eq,start);
	input clk,lt,gt,eq,start;
	output reg lda,ldb,sel1,sel2,sel_in,done;
	reg [2:0] state;
	parameter s0=3'b000, s1=3'b001, s2=3'b011,s3=3'b010,s4=3'b011,s5=3'b101;
	
	always @(posedge clk) begin
    case(state)
        s0: if(start) state <= s1;
        s1: state <= s2;
        s2: if(eq) state <= s5;
            else if(lt) state <= s3;
            else state <= s4;
        s3: if(eq) state <= s5;
            else if(lt) state <= s3;
            else state <= s4;
        s4: if(eq) state <= s5;
            else if(lt) state <= s3;
            else state <= s4;
        s5: state <= s5;
        default: state <= s0;
    endcase
end

always @(*) begin
    lda = 0; ldb = 0; sel1 = 0; sel2 = 0; sel_in = 0; done = 0;

    case(state)
        s0: begin sel_in=1; lda=1; end
        s1: begin sel_in=1; ldb=1; end
        s2, s3, s4: begin
            if(eq) done=1;
            else if(lt) begin sel1=1; ldb=1; end
            else begin sel2=1; lda=1; end
        end
        s5: done=1;
    endcase
end

endmodule