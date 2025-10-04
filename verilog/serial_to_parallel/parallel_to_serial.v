
module parallel_to_serial
(input clk, 
input load,
input [7:0] parallel_in,
output serial_out);

reg [7:0] shift_register;

integer i;
always @(posedge clk) begin
    if (load)
        shift_register <= parallel_in;
    else
        shift_register <= {1'b0, shift_register[7:1]};  
end

assign serial_out = shift_register[0];
endmodule

