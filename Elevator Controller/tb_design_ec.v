`timescale 1ns / 1ps

module tb_design_ec;

reg clk;
reg rst;
reg open;
reg [3:0] request;

wire [1:0] current_floor;
wire moving_up;
wire moving_down;
wire door_open;
wire door_close;

// DUT instantiation
design_ec dut (
    .clk(clk),
    .rst(rst),
    .open(open),
    .request(request),
    .current_floor(current_floor),
    .moving_up(moving_up),
    .moving_down(moving_down),
    .door_open(door_open),
    .door_close(door_close)
);

// Clock generation (10 ns period)
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    open = 0;
    request = 4'b0000;

    // Reset
    #20;
    rst = 0;

    // Request floor 3
    #10;
    request = 4'b1000;
    #10;
    request = 4'b0000;

    // Request floor 0 while elevator is moving up
    #30;
    request = 4'b0001;
    #10;
    request = 4'b0000;

    // Request floor 2
    #50;
    request = 4'b0100;
    #10;
    request = 4'b0000;

    // Manually open door
    #100;
    open = 1;
    #10;
    open = 0;

    #200;
    $finish;
end

// Monitor signals
initial begin
    $monitor("Time=%0t  Floor=%0d  Req=%b  State: UP=%b DOWN=%b DoorOpen=%b DoorClose=%b",
              $time,
              current_floor,
              request,
              moving_up,
              moving_down,
              door_open,
              door_close);
end

endmodule