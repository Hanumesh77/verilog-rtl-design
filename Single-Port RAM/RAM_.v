`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 19.04.2026 09:53:39
// Design Name: 
// Module Name: RAM_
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


module RAM_(input clk,rst,input [7:0] data_in,input enable,input read_enable,input [2:0] index,output reg [7:0] data_out);
reg [7:0] memory [7:0];
integer i;
always@(posedge clk or posedge rst)
begin
    if(rst)begin
      //index<=0; 
      data_out<=0;
      for(i=0;i<8;i=i+1)
      begin
         memory[i]<=0;
       end  
    end
    else begin
      if(enable)
      begin
         memory[index]<=data_in; 
         end
      else if(read_enable)
       begin
         data_out<=memory[index];
         end
      end
    end   
endmodule
