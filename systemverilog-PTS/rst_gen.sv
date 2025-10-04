module rst_gen( 
	input logic clk,
	output logic rst);

	initial begin
		rst='b0;
		repeat(5) @(posedge clk);
		rst='b1;
	end
endmodule
