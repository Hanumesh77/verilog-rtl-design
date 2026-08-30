`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.04.2026 12:45:59
// Design Name: 
// Module Name: FIFO_memory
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


module FIFO_memory(input clk,reset,memory_rd,memory_wr,
input [7:0] data_in,output full,output empty,
output reg [7:0] data_out);
reg [7:0] memory [7:0];
reg [3:0] count;
reg [2:0] read_ptn;
reg [2:0] write_ptn;
assign full=(count==8);
assign empty=(count==0);
always@(posedge clk or posedge reset)
begin
   if(reset)
     begin
        count<=0;
        read_ptn<=0;
        write_ptn<=0;
     end
    else
      begin
        if(memory_wr && !full)
        begin
            memory[write_ptn]<=data_in;
            write_ptn<=write_ptn+1;
            count<=count+1;
         end
         else if(memory_rd && !empty)
         begin
            data_out<=memory[read_ptn];
            read_ptn=read_ptn+1;
            count<=count-1;
         end   
      end 
   end    
endmodule
