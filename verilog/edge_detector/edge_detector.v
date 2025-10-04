module edge_detector#(parameter POSEDGE=1'b1,NEGEDGE=1'b0)
	(
	input data_in,clk,rst,
	output reg edge_detect);
	
	reg data_in_prev;	
	always @(posedge clk)
	begin
		if(rst)
			edge_detect=0;
		else if(POSEDGE==1)
			edge_detect=(data_in!=data_in_prev) && (data_in)?'b1:'b0;
		else
			edge_detect=(data_in!=data_in_prev) && (~data_in)?'b1:'b0;
		data_in_prev= data_in;
	end

endmodule
	
