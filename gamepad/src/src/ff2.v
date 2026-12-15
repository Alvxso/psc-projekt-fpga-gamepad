module ff2(
	input wire CLK,
	input wire RST,
	input wire D,
	output reg Q
	);		   
	
	reg ff1;
	
	always @(posedge CLK) begin
		if (RST) begin
			Q <= 1'b0;
			ff1 <= 1'b0;
		end else begin
			ff1 <= D;
			Q <= ff1;
		end
	end
	
	
endmodule