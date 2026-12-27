`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 16:20:30
// Design Name: 
// Module Name: Dual_port_ram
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


module Dual_port_ram(
  input clk,
  
  input wr_en_A,                     // port A declaration
  input [3:0] add_A,
  input [7:0] data_in_A,
  output reg [7:0] data_out_A,
  
  input wr_en_B,                     // port B declaration
  input [3:0] add_B,
  input [7:0] data_in_B,
  output reg [7:0] data_out_B 
);

reg [7:0] mem [15:0];                //memory declaration
always@(posedge clk)                 //portA operation
begin
  if(wr_en_A)
     mem[add_A[3:0]] <= data_in_A;
  else
     data_out_A <= mem[add_A[3:0]];
end

always@(posedge clk)                 //portB operation
begin
  if(wr_en_B)
     mem[add_B[3:0]] <= data_in_B;
  else
     data_out_B <= mem[add_B[3:0]];
end
endmodule
