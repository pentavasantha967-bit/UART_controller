module tx_(input clk,tx_start,input[7:0]d_in,input reset,output reg tx_out,tx_busy,tx_done);
reg[2:0]baudc=3'd0;
reg[3:0]bc=4'b0;
reg[9:0]tx_data=10'd0;
reg state=1'b0;
parameter idle=1'b0,start=1'b1;
always@(posedge clk)begin
if(!reset)begin
{tx_out,tx_busy}<=2'b10;
baudc<=3'd0;
bc<=4'b0;
state<=idle;
tx_done<=1'b0;
end
else begin
case(state)
idle:begin 
         bc<=4'b0;
         baudc<=3'd0;
         if(tx_start)begin
            tx_data<={1'b1,d_in,1'b0};
            tx_busy<=1'b1;
            tx_done<=1'b0;
            state<=start;
            end
           else begin
            tx_busy<=1'b0;
            tx_out<=1'b1;
            state<=idle;
            end
       end
start:begin
casez({baudc==3'd3,bc>=4'd10})
2'b11:begin
                 baudc<=3'd0;
                 tx_busy<=1'b0;
                 if(bc==4'd11)begin
                 state<=idle;
                 tx_done<=1'b0;
                 bc<=4'd0;
                 end
                 else begin
                 bc<=bc+4'b1;
                 tx_done<=1'b1;
                 end
                 end
2'b10:begin
                 baudc<=3'd0;
                 tx_out<=tx_data[bc];
                 bc<=bc+4'b1;
                 state<=start;
                end
2'b0?:begin
                          baudc<=baudc+3'd1;
                          state<=start;
                        end
default:begin
baudc<=3'd0;
bc<=4'b0;
tx_done<=1'b0;
state<=idle;
tx_busy<=1'b0;
tx_out<=1'b1;
end
endcase
end
endcase
end
end
endmodule