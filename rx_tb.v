module UART_rx_tb;
reg clk,rx_in,reset;
wire[7:0]rx_out;
wire flag_e,data_valid;
rx dut(.clk(clk),.reset(reset),.rx_in(rx_in),.rx_out(rx_out),.flag_e(flag_e),.data_valid(data_valid));
initial begin
clk=1;
rx_in=1;
end
always
#5 clk<=~clk;
initial begin
reset=0;
#9 reset=1;
#40 rx_in=0;
#40 rx_in=1;
#40 rx_in=0;
#40 rx_in=1;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=1;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=1;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
#40 rx_in=0;
end
endmodule