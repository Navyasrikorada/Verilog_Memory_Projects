`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 23:20:12
// Design Name: 
// Module Name: Register_file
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


module Register_file(
    input clk,
    input wr_en,
    input [3:0] wr_add,
    input [7:0] wr_data,
    input [3:0] rd_add_a,
    output reg [7:0] rd_data_a,
    input [3:0] rd_add_b,
    output reg [7:0] rd_data_b

);
reg [7:0] mem [15:0];
always@(posedge clk)
begin
  if(wr_en)
       mem[wr_add] <= wr_data;
  end
always @(*)
begin
   rd_data_a = mem[rd_add_a];
   rd_data_b = mem[rd_add_b];
end
endmodule


/*module Register_file(
    input clk,
    input wr_en,
    input [3:0] wr_add,
    input [7:0] wr_data,
    input [3:0] rd_add_a,
    output [7:0] rd_data_a,
    input [3:0] rd_add_b,
    output [7:0] rd_data_b

);
reg [7:0] mem [15:0];
always@(posedge clk)
begin
  if(wr_en)
       mem[wr_add] <= wr_data;
  end
assign rd_data_a = mem[rd_add_a];
assign rd_data_b = mem[rd_add_b];
endmodule*/
