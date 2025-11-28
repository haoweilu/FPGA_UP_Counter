module div100(
	input clk,
	output reg clk_div
);

reg [30:0]cnt=0;


always @(posedge clk) begin

	if(cnt==10000000)begin
		cnt <= 0;
		clk_div <= ~clk_div;
	end else begin
		cnt <= cnt + 1;
	end

end

endmodule