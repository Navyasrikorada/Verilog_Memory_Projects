`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.12.2026 23:20:33
// Design Name: 
// Module Name: Register_file_tb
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


module Register_file_tb;

    reg clk;
    reg wr_en;
    reg [3:0] wr_add;
    reg [7:0] wr_data;

    reg [3:0] rd_add_a;
    wire [7:0] rd_data_a;

    reg [3:0] rd_add_b;
    wire [7:0] rd_data_b;

    // DUT Instantiation
    Register_file uut (
        .clk(clk),
        .wr_en(wr_en),
        .wr_add(wr_add),
        .wr_data(wr_data),
        .rd_add_a(rd_add_a),
        .rd_data_a(rd_data_a),
        .rd_add_b(rd_add_b),
        .rd_data_b(rd_data_b)
    );

    // Clock Generation
    always #5 clk = ~clk;

    initial begin

        // Initial Values
        clk = 0;
        wr_en = 0;
        wr_add = 4'b0000;
        wr_data = 8'b00000000;
        rd_add_a = 4'b0000;
        rd_add_b = 4'b0000;

        // WRITE OPERATION

        // Write 50 into R0
        @(negedge clk);
        wr_en = 1'b1;
        wr_add = 4'b0000;
        wr_data = 8'b00110010;

        // Write 100 into R1
        @(negedge clk);
        wr_add = 4'b0001;
        wr_data = 8'b01100100;

        // Write 25 into R2
        @(negedge clk);
        wr_add = 4'b0010;
        wr_data = 8'b00011001;

        // Write 200 into R3
        @(negedge clk);
        wr_add = 4'b0011;
        wr_data = 8'b11001000;

        // READ OPERATION
        @(negedge clk);
        wr_en = 1'b0;

        // Read R0 and R1 simultaneously
        rd_add_a = 4'b0000;
        rd_add_b = 4'b0001;
        #1;
        $display("R0 = %b, R1 = %b",
                  rd_data_a, rd_data_b);

        // Read R2 and R3 simultaneously
        rd_add_a = 4'b0010;
        rd_add_b = 4'b0011;
        #1;
        $display("R2 = %b, R3 = %b",
                  rd_data_a, rd_data_b);

        // Both ports read R1
        rd_add_a = 4'b0001;
        rd_add_b = 4'b0001;
        #1;
        $display("Port A = %b, Port B = %b",
                  rd_data_a, rd_data_b);

        // TEST WRITE DISABLE
        wr_add = 4'b0001;
        wr_data = 8'b11111010;
        wr_en = 1'b0;

        @(posedge clk);
        #1;
        rd_add_a = 4'b0001;
        #1;
        $display("R1 after disabled write = %b",
                  rd_data_a);

        // OVERWRITE R2
        @(negedge clk);
        wr_en = 1'b1;
        wr_add = 4'b0010;
        wr_data = 8'b01001011;

        @(negedge clk);
        wr_en = 1'b0;
        rd_add_a = 4'b0010;
        rd_add_b = 4'b0011;
        #1;
        $display("Updated R2 = %b, R3 = %b",
                  rd_data_a, rd_data_b);

        #10;
        $finish;

    end

endmodule
