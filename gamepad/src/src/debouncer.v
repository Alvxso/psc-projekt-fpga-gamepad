

module debouncer#(
	parameter DEBOUNCE_CYCLE = 2_000_000  
	)(
	input wire CLK,
	input wire RST,
	input wire IN,
	output reg OUT
	);			  
	
	reg [20:0] cnt;
	
	always @(posedge CLK) begin
        if (RST) begin
            OUT <= 1'b0;
            cnt <= 21'd0;
        end else if (IN == OUT) begin
            cnt <= 21'd0;
        end else begin
            if (cnt == DEBOUNCE_CYCLE - 1) begin
                OUT <= IN;
                cnt <= 21'd0;
            end else begin
                cnt <= cnt + 21'd1;
            end
        end
    end
		
endmodule