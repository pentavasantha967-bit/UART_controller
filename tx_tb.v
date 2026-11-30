module UART_tb;
reg clk,reset,tx_start;
reg[7:0]d_in;
wire tx_out,tx_busy,tx_done;
tx_ uut(.clk(clk),.tx_start(tx_start),.d_in(d_in),.tx_out(tx_out),.tx_busy(tx_busy),.tx_done(tx_done));
initial begin
clk=1;
d_in=5;
end
always
#5 clk<=~clk;
always
#100 d_in=d_in+2;
initial begin
$monitor ("time<=%0t  reset<=%b  tx_start<=%b tx_out<=%b tx_busy<=%b tx_done=%b",$time,reset,tx_start,tx_out,tx_busy,tx_done);
end
initial begin
#1 reset=0;
#1 tx_start=0;
#6 reset=1;
#3 tx_start=1;
#20 tx_start=0;
#500 tx_start=1;
#20 tx_start=0;
end
endmodule