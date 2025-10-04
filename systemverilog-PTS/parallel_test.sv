`include "generator.sv"
`include "driver.sv"
`include "monitor.sv"
`include "scoreboard.sv"
module tb ();
   reg clk;
   logic rst;
      
   localparam NUM_ITEMS = 10;
   pts_intf bus(clk,rst);
   //-----
   // Clock generator
   //----
   clk_gen clk_inst(.clk);
   //-----
   // Reset generator
   //----
   rst_gen rst_inst(.clk,.rst);	
   //-----
   // Generator
   //----
   my_generator #(NUM_ITEMS) gen=new();
   int ok;
   initial ok=gen.randomize();


    //-----
   // Signal driver driver
   //----
   
   driver d = new(.vif(bus), .gen(gen));
   
   my_monitor m_driver = new(bus, 1);

   my_monitor m_dut = new(bus, 0);

   scoreboard sb=new(m_driver,m_dut);

   parallel_to_serial
     dut
       (.bus(bus));
   
   /*initial begin
       @ (posedge rst); // wait for reset to be raised
           repeat (10) @ (posedge clk);  // flush time for design
      $finish ();      // End the simulation when stimuli are done
   end // initial begin*/

   initial begin
              #5000ns;
              $display("Timeout – simulation finished");
              $finish;
       end
       
    initial begin
	    @ (posedge rst); 
        fork
	    d.run();
            m_driver.run();
            m_dut.run();
        join_none
    end

    final begin
        sb.run();
    end
     
   
endmodule

