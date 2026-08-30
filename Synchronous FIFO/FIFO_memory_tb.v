`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.04.2026 10:16:28
// Design Name: 
// Module Name: FIFO_memory_tb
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


module FIFO_memory_tb;
reg clk;
reg reset;
reg memory_rd;
reg memory_wr;
reg [7:0] data_in;
wire [7:0] data_out;
wire full;
wire empty;
FIFO_memory uut (
    .clk(clk),
    .reset(reset),
    .memory_rd(memory_rd),
    .memory_wr(memory_wr),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);
always #5 clk = ~clk;
initial begin
    clk = 0;
    reset = 1;
    memory_rd = 0;
    memory_wr = 0;
    data_in = 0;
    #10 reset = 0;
    #10 memory_wr = 1; data_in = 8'hA1;
    #10 data_in = 8'hB2;
    #10 data_in = 8'hC3;
    #10 data_in = 8'hD4;
    #10 memory_wr = 0;
    #20 memory_rd = 1;
    #10 memory_rd = 1;
    #10 memory_rd = 1;
    #10 memory_rd = 1;
    #10 memory_rd = 0;
    #50 $finish;
end
endmodule