module div_by_8_test;

 reg clk=0,rst;
 wire clk_out;
  div_by_8 div_by_8_inst(
	  .clk(clk),
	  .rst(rst),
	  .clk_out(clk_out)
  );
  task expect;
	  input  exp_clk_out;
	  begin
		  if(exp_clk_out!=clk_out)
		  begin
			$display("TEST FAILED");
      			$display("At time %0d clk=%b,clk_out=%b",
              	 		$time, clk,clk_out);
      			$display("clk_out should be %b", exp_clk_out);
      			$finish;
		end
		else begin
			$display("At time %0d clk=%b,clk_out=%b",
               		$time,clk,clk_out);
		     end
	     end
  endtask

initial repeat (50) begin #5 clk=1; #5 clk=0; end
initial begin

	rst=1;@(negedge clk) expect(1);
	rst=0;@(negedge clk) expect(1);
	rst=0;@(negedge clk) expect(1);
	rst=0;@(negedge clk) expect(1);
	rst=0;@(negedge clk) expect(0);
	rst=0;@(negedge clk) expect(0);
	rst=0;@(negedge clk) expect(0);
	rst=0;@(negedge clk) expect(0);
	rst=0;@(negedge clk) expect(1);
	

	$display("TEST PASSED");
     	$finish;
 end
endmodule

