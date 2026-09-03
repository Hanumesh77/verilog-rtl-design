`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 13.06.2026 12:56:04
// Design Name: 
// Module Name: design_ec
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


module design_ec(input clk,rst,open,input [3:0] request,output reg [1:0] current_floor,output reg moving_up,moving_down,door_open,door_close);
reg [3:0] door_timer;
reg [1:0] persons;
reg [3:0] pending_req;
reg [1:0] target_floor;
reg direction;
reg [1:0] state;
parameter IDLE=2'b00;
parameter MOVING_UP=2'b01;
parameter MOVING_DOWN=2'b10;
parameter DOOR_OPEN=2'b11;
always@(posedge clk or posedge rst)
begin
  if(rst) begin
    current_floor<=1;
    state<=IDLE;
    door_open<=0;
    moving_up<=0;
    moving_down<=0;
    door_close<=0;
    door_timer<=0;
    direction<=1;
  end
  else begin
  pending_req <= pending_req | request;
  if(direction) begin
    if(current_floor == 0) begin
        if(pending_req[1])
            target_floor <= 1;
        else if(pending_req[2])
            target_floor <= 2;
        else if(pending_req[3])
            target_floor <= 3;
        else
            direction <= 0;
    end
    else if(current_floor == 1) begin
        if(pending_req[2])
            target_floor <= 2;
        else if(pending_req[3])
            target_floor <= 3;
        else if(pending_req[0])
            direction <= 0;
    end
    else if(current_floor == 2) begin
        if(pending_req[3])
            target_floor <= 3;
        else
            direction <= 0;
    end
    else begin
        direction <= 0;
    end
   end
   else begin          
    if(current_floor == 3) begin
        if(pending_req[2])
            target_floor <= 2;
        else if(pending_req[1])
            target_floor <= 1;
        else if(pending_req[0])
            target_floor <= 0;
        else
            direction <= 1;
    end
    else if(current_floor == 2) begin
        if(pending_req[1])
            target_floor <= 1;
        else if(pending_req[0])
            target_floor <= 0;
        else if(pending_req[3])
            direction <= 1;
    end
    else if(current_floor == 1) begin
        if(pending_req[0])
            target_floor <= 0;
        else
            direction <= 1;
    end
    else begin      
        direction <= 1;
    end
end
   case(state)
     IDLE: begin
       if(open) begin
         state<=DOOR_OPEN;
       end
       if(pending_req!=0) begin
         if(target_floor<current_floor) begin
            state<=MOVING_DOWN;
         end
         else if(target_floor>current_floor) begin
            state<=MOVING_UP;
         end
         else if(target_floor==current_floor) begin
            state<=DOOR_OPEN;
         end
       end
     end
     MOVING_UP: begin
       moving_up<=1;
       direction<=1;
       moving_down<= 0;
       door_open<= 0;
       current_floor<=current_floor+1;
         if(target_floor==current_floor) begin
           state<=DOOR_OPEN;
         end
     end
     MOVING_DOWN: begin
       moving_down<=1;
       direction<=0;
       moving_up<=0;
       door_open<=0;
        current_floor<=current_floor-1;
         if(target_floor==current_floor) begin
           state<=DOOR_OPEN;
         end
     end
     DOOR_OPEN: begin
       door_open<=1;
         door_timer<=door_timer+1;
         if(door_timer==9) begin
           door_close<=1;
           door_open <= 0;
           moving_up <= 0;
           moving_down <= 0;
            pending_req[current_floor] <= 0; 
            door_timer <= 0;   
           state<=IDLE;
         end
         else begin
           door_close<=0;
         end    
     end
   endcase
  end
end
endmodule