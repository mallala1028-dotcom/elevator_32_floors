//elevator_32_floors//
module ele_32(input clk,rst,input[4:0]req_floor,output reg up,down,stop,door,light,fan,output [4:0] y);
reg [4:0]cu_f; //currentfloor//
always @(posedge clk or posedge rst)
begin
if(rst)begin
cu_f<=0;
up<=0;
down<=0;
door<=0;
stop<=0;
light<=0;
fan<=0;
end
else begin
if(req_floor<=5'd31)begin
if(req_floor>cu_f)begin
cu_f<=cu_f+1;
up<=1;
down<=0;
door<=0;
stop<=0;
fan<=1;
light<=1;
end

if(req_floor<cu_f)begin
cu_f<=cu_f-1;
up<=0;
down<=1;
door<=0;
stop<=0;
fan<=1;
light<=1;
end

if(req_floor==cu_f)begin
up<=0;
down<=0;
door<=1;
stop<=1;
light<=0;
fan<=0;
end
end
end
end
assign y=cu_f;
endmodule


//testbench//
module tb_ele_32;
reg clk,rst;
reg [4:0]req_floor;
wire [4:0]y;
wire up,down,stop,door,fan,light;
ele_32 dut(.*);
always #10 clk=~clk;
initial begin
clk=1'b0;
rst=1'b1;
//req_floor=5'b11100;
#50;rst=1'b0; req_floor=5'b11100;
end
endmodule

