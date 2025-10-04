module edge_detector_test;
 
 reg clk,data_in,rst;
 wire edge_detect_pos,edge_detect_neg;


 edge_detector#(
	 .POSEDGE(1'b1),
	 .NEGEDGE(1'b0)
 )
 edge_detector_pos_inst
 (
	 .clk (clk),
	 .data_in (data_in),
	 .rst(rst),
	 .edge_detect (edge_detect_pos)
 );

 edge_detector#(
	 .POSEDGE(1'b0),
	 .NEGEDGE(1'b1)
 )
  edge_detector_neg_inst
 (
	 .clk (clk),
	 .data_in (data_in),
	 .rst(rst),
	 .edge_detect (edge_detect_neg)
 );

 /* initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end*/

 task expect;
	 input exp_pos_edge,exp_neg_edge;
	 begin
	 #1;
	 if(edge_detect_pos!=exp_pos_edge||edge_detect_neg!=exp_neg_edge)
	 begin
		 $display("TEST FAILED");
      		$display("At time %0d data_in=%b,edge_pos=%b, edge_neg=%b",
              	 	$time, data_in,edge_detect_pos,edge_detect_neg);
      		$display("edge_detect_pos should be %b, edge_detect_neg should b			e %b ", exp_pos_edge,exp_neg_edge);
      		$finish;
	end
	else begin
		 $display("At time %0d data_in=%b,edge_pos=%b,edge_neg=%b",
               		$time,data_in,edge_detect_pos, edge_detect_neg);
       end
       end
 endtask



initial repeat (20) begin #5 clk=1; #5 clk=0; end

 initial @(negedge clk) begin
     data_in=0;rst=1; @(negedge clk) expect(0,0);
     data_in=1;rst=0;  @(negedge clk) expect(1,0);
     data_in=1;rst=0;  @(negedge clk) expect(0,0);
     data_in=0;rst=0;  @(negedge clk) expect(0,1);
     data_in=0;rst=0;  @(negedge clk) expect(0,0);
     $display("TEST PASSED");
     $finish;
 end
endmodule

	


