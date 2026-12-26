`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 10:42:47
// Design Name: 
// Module Name: Synchronous_FIFO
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


module Synchronous_FIFO(
   input rst,
   input clk,
   input rd_en,
   input wr_en,
   input [7:0]data_in,
   output reg [7:0]data_out,
   output full,
   output empty
   );
reg [7:0] mem [15:0];
reg [4:0]rd_ptr;
reg [4:0]wr_ptr;
//write operation
always@(posedge clk or negedge rst)
begin
if(!rst) begin
    wr_ptr <= 5'b00000;
end
else if(wr_en && !full) begin
    mem[wr_ptr[3:0]] <= data_in;
    wr_ptr <= wr_ptr + 1;
end
end
//read operation
always@(posedge clk or negedge rst)
begin
if(!rst) begin
     rd_ptr <= 5'b00000;
     data_out <= 8'b00000000;
end
else if(rd_en && !empty) begin
      data_out <= mem[rd_ptr[3:0]];
      rd_ptr <= rd_ptr + 1;
end
end
assign full = (wr_ptr[4] != rd_ptr[4]) &&
                  (wr_ptr[3:0] == rd_ptr[3:0]);

assign empty = (wr_ptr == rd_ptr);

endmodule
