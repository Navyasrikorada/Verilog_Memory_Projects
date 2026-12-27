`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.12.2026 16:20:54
// Design Name: 
// Module Name: Dual_port_ram_tb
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


module Dual_port_ram_tb;
reg clk;
reg wr_en_A;                       // Port A signals
reg [3:0] add_A;
reg [7:0] data_in_A;
wire [7:0] data_out_A;
reg wr_en_B;                       //Port B signals
reg [3:0] add_B;
reg [7:0] data_in_B;
wire [7:0] data_out_B;
Dual_port_ram DUT(                    // DUT Instantiation
   .clk(clk),
   .wr_en_A(wr_en_A),
   .add_A(add_A),
   .data_in_A(data_in_A),
   .data_out_A(data_out_A),
   .wr_en_B(wr_en_B),
   .add_B(add_B),
   .data_in_B(data_in_B),
   .data_out_B(data_out_B)
 );
always #5 clk = ~clk;
initial
begin
clk = 0;
wr_en_A = 0;
add_A = 0;
data_in_A = 0;
wr_en_B = 0;
add_B = 0;
data_in_B = 0;
@(negedge clk);                      // TEST 1: Write using Port A
wr_en_A = 1'b1;
add_A = 4'b1000;
data_in_A = 8'b00001111;
@(negedge clk);                       // TEST 2: Write using Port B
wr_en_B = 1'b1;
add_B = 4'b1001;
data_in_B = 8'b00110011;
@(negedge clk);                        // TEST 3: Simultaneous write on both ports  
wr_en_A = 1'b1;
add_A = 4'b0010;
data_in_A = 8'b10101010;
wr_en_B = 1'b1;
add_B = 4'b0011;
data_in_B = 8'b11110000;

@(negedge clk);                         // TEST 4: Simultaneous read on both ports
wr_en_A = 1'b0;
wr_en_B = 1'b0;
add_A = 4'b1000;
add_B = 4'b1001;
@(negedge clk);                         // TEST 5: Simultaneous read on both ports
wr_en_A = 1'b0;
wr_en_B = 1'b0;
add_A = 4'b0010;
add_B = 4'b0011;
@(negedge clk); 
add_A = 4'b1010;
add_B = 4'b0110;
@(negedge clk); 
$finish;
end
endmodule
