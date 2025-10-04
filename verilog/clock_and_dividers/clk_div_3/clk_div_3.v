module div_by_3 (input clk,rst, output clk_out);
    reg [1:0] cnt;
    always @ (posedge clk)
	    if(rst)
		    cnt=2'b0;
	    else
       		cnt <= cnt [1] ? 'b0 : (cnt + 1'b1);
    assign clk_out = ~cnt [1];
endmodule

