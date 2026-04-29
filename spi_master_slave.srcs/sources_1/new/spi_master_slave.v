`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/24/2026 02:14:26 PM
// Design Name: 
// Module Name: spi_master_slave
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module master(
input clk,rst,start,
input miso,
input [7:0]data_in,
output reg[7:0]data_out,
output reg mosi,
output reg cs,
output reg sclk,
output reg[7:0]trans_data,
output reg[7:0]rec_data);

reg[2:0]state,next_state;
reg [3:0]count;
parameter IDLE=3'b000;
parameter SHIFT=3'b001;
parameter SAMPLE=3'b011;
parameter STOP=3'b011;

always @(posedge clk or posedge rst)begin
if(rst)begin
trans_data<=8'b0;
rec_data<=8'b0;
sclk<=0;
cs<=1;
count<=0;
state<=IDLE;
end
else
state<=next_state;
end
always @(posedge clk or posedge rst)begin
$display ($time,"state=%b count=%b sclk=%b recieved_data=%b miso=%b",state,count,sclk,rec_data,miso);
case(state)
IDLE:begin
if(start)begin
trans_data<=data_in;
next_state<=SHIFT;
trans_data<=0;
rec_data<=0;
cs<=0;
count<=0;
sclk<=0;
end
else
next_state<=IDLE;
end
SHIFT:begin
if(count<=9)begin
sclk<=0;
mosi<=trans_data[count];
next_state<=SAMPLE;
end
else begin
next_state<=STOP;
end
end
SAMPLE:begin
sclk<=1;
rec_data[count]<=miso;
count<=count+1;
next_state<=SHIFT;
end
STOP:begin
next_state<=IDLE;
rec_data<=data_out;
sclk<=0;
end
endcase
end
endmodule

//slaveee
module spi_slave(
input clk,rst,sclk,cs,
input mosi,
input [7:0]data_in,
output reg[7:0]data_out,
output reg miso,
output reg[7:0]trans_data,
output reg[7:0]rec_data);

reg[2:0]state,next_state;
reg [3:0]count;
parameter IDLE=3'b000;
parameter SHIFT=3'b001;
parameter SAMPLE=3'b010;
parameter STOP=3'b011;

always @(posedge clk or posedge rst)begin
if(rst)begin
trans_data<=8'b0;
rec_data<=8'b0;
count<=0;
state<=IDLE;
end
else
state<=next_state;
end
always @(posedge clk or posedge rst)begin
//$display ($time,"state=%b count=%b recieved_data=%b mosi=%b",state,count,rec_data,mosi);
case(state)
IDLE:begin
if(cs==0)begin
next_state<=SHIFT;
trans_data<=0;
rec_data<=0;
count<=0;
end
else
next_state<=IDLE;
end

SHIFT:begin
if(count<=9)begin
miso<=trans_data[count];
trans_data<=data_in;
next_state<=SAMPLE;
end
else begin
next_state<=STOP;
end
end
SAMPLE:begin
rec_data[count]<=mosi;
count<=count+1;
next_state<=SHIFT;
end
STOP:begin
data_out<=trans_data;
next_state<=IDLE;
end
endcase
end
endmodule
