`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/24/2026 02:15:13 PM
// Design Name: 
// Module Name: spi_master_slave_tb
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

module spi_master_slave_tb();
reg clk,rst,start;
reg [7:0]m_data_in;
reg [7:0]s_data_in;
wire cs,sclk;
wire miso,mosi;
wire [7:0]m_data_out;
wire [7:0]s_data_out;
spi_master s1(.clk(clk),.start(start),.rst(rst),.cs(cs),.sclk(sclk),.miso(miso),.mosi(mosi),.data_in(m_data_in),.data_out(m_data_out));
spi_slave s2(.clk(clk),.rst(rst),.cs(cs),.sclk(sclk),.miso(miso),.mosi(mosi),.data_in(s_data_in),.data_out(s_data_out));
always #10 clk=~clk;
initial begin
clk=0;
rst=1;
#5 rst=0;
m_data_in=8'b10101100;
s_data_in=8'b11001010;
start=1;#10;
start=0;
#1000; $finish;
end
endmodule