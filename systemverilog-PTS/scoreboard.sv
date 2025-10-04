//`include "monitor.sv"
class scoreboard#(parameter NUM_ITEMS=10);
    //localparam int NUM_ITEMS = 10;
    my_monitor m_drv, m_dut;
    int err_count;

    function new(input my_monitor m_drv, input my_monitor m_dut);
        this.m_drv = m_drv;
        this.m_dut = m_dut;
        this.err_count = 0;
    endfunction

    function void run();
        for(int i=0; i<NUM_ITEMS; i++) begin
            for(int j=0; j<8; j++) begin
                if(m_drv.data[i][j] !== m_dut.data[i][j]) begin
                    $error("Error item %0d bit %0d: EXPECTED %b ACTUAL %b", i, j, m_drv.data[i][j], m_dut.data[i][j]);
                    err_count++;
                end
		else
			$display("god %d",m_drv.data[i][j] );
            end
        end
        if(err_count != 0) $display("TEST FAIL with %d errors",err_count);
        else $display("\n\nTEST PASS\n\n");
endfunction
endclass

