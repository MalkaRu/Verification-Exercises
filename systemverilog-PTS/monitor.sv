class my_monitor#(parameter NUM_ITEMS=10);
    logic [NUM_ITEMS-1:0][7:0] data;
    int mon_item_cnt;
    int mon_cycle_cnt;
    virtual pts_intf vif;
    bit from_driver;

    function new(input virtual pts_intf vif, input bit from_driver);
        this.mon_item_cnt = 0;
        this.mon_cycle_cnt = 0;
        this.from_driver = from_driver;
	this.vif = vif;
    endfunction

    task run();
        forever begin
                if(from_driver)
	       	begin
			 @(posedge vif.clk);
			if(vif.cb_monitor.load)
			begin
                   	 	data[mon_item_cnt] <= vif.cb_monitor.parallel_in;
                    				`ifdef MONITOR_LOG_ON
				 $display ("TIME [%0t] : ITEM %0d : Received parallel in: %h", $time (), mon_item_cnt, parallel_in);	 
				`endif
				repeat (8);
                		mon_item_cnt++;
			end
		end
            	else begin
                		mon_cycle_cnt = 0;
				@(posedge vif.cb_monitor.load);
				@(posedge vif.clk);

                		repeat(8) begin
               				data[mon_item_cnt][mon_cycle_cnt++] <= vif.cb_monitor.serial_out;
					`ifdef MONITOR_LOG_ON	        
	      				 $display ("TIME [%0t] : Received serial out [%0d] = %b", $time (), (mon_cycle_cnt - 1),vif.cb_monitor.serial_out );	    
					`endif	    
				
                    			@(posedge vif.clk);
                		end
                		mon_item_cnt++;
			//end
            	end
        end
    endtask
endclass

