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

