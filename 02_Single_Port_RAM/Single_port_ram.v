`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 14:46:18
// Design Name: 
// Module Name: Single_port_ram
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


module Single_port_ram(
   input clk,
   input wr_en,
   input [2:0]add,
   input [7:0]data_in,
   output reg [7:0]data_out
   );
 reg [7:0] mem [7:0];
 always@(posedge clk)
 begin
 if(wr_en)
    begin
       mem[add[2:0]] <= data_in;      //write operation
    end
 else
    begin
        data_out <= mem[add[2:0]];    //read operation
    end
 end
endmodule
