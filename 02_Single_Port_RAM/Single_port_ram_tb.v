`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 14:46:44
// Design Name: 
// Module Name: Singlr_port_ram_tb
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


module Singlr_port_ram_tb();
reg clk;
reg wr_en;
reg [2:0]add;
reg [7:0]data_in;
wire [7:0]data_out;
Single_port_ram DUT(
    .clk(clk),
    .wr_en(wr_en),
    .add(add),
    .data_in(data_in),
    .data_out(data_out)
);
initial 
begin
    clk = 0;
    forever #5 clk = ~clk;
end
initial
begin
  clk = 0;
  wr_en = 0;
  add = 0;
  data_in = 0;
  #10 ;
  wr_en = 1'b1;
  add = 3'b010;
  data_in = 8'b00001111;
  #10;
  wr_en = 1'b1;
  add = 3'b011;
  data_in = 8'b01010101;
  #10;
  wr_en = 1'b1;
  add = 3'b100;
  data_in = 8'b10101010;
  #10;
  wr_en = 1'b1;
  add = 3'b000;
  data_in = 8'b01100110;
  #10;
  wr_en = 1'b0;
  add = 3'b010;
  #10;
  wr_en = 1'b0;
  add = 3'b011;
  #10;
  wr_en = 1'b0;
  add = 3'b000;
#10 $finish;
end
endmodule
