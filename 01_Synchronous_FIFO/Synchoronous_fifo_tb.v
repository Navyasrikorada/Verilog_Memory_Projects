`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 26.12.2026 11:07:42
// Design Name: 
// Module Name: Synchronous_FIFO_tb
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


module Synchronous_FIFO_tb;
    reg clk;
    reg rst;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full;
    wire empty;

    integer i;
 Synchronous_FIFO uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
  );
 initial 
 begin
    clk = 0;
    forever #5 clk = ~clk;
 end
 initial
 begin
    rst = 0;          //initializing inputs
    wr_en = 0;
    rd_en = 0;
    data_in = 0;
    #10  rst = 1 ;      // applying reset
    #10 $display("After Reset: EMPTY = %b", empty);
    wr_en = 1;          // Write 16 values into FIFO
    for (i = 0; i < 16; i = i + 1) begin
         @(negedge clk);
         data_in = i + 1;
     end
     @(negedge clk);
     wr_en = 0;
#1 $display("After 16 Writes: FULL = %b", full);

   rd_en = 1;                      // Read 16 values from FIFO
   for (i = 0; i < 16; i = i + 1) begin
            @(posedge clk);
            #1;
            $display("Read Data = %d", data_out);
    end
   @(negedge clk);
   rd_en = 0;
   #1 $display("After 16 Reads: EMPTY = %b", empty);
#20 $finish;
end

endmodule
