`timescale 1ns / 1ps
module RAM_tb;
    reg clk;
    reg rst;
    reg [7:0] data_in;
    reg enable;
    reg read_enable;
    reg [2:0] index;
    wire [7:0] data_out;
    RAM_ uut (
        .clk(clk),
        .rst(rst),
        .data_in(data_in),
        .enable(enable),
        .read_enable(read_enable),
        .index(index),
        .data_out(data_out)
    );
    always #5 clk = ~clk;
    initial begin
        clk = 0;
        rst = 1;
        enable = 0;
        read_enable = 0;
        data_in = 0;
        index = 0;
        #10;
        rst = 0;
        enable = 1;
        read_enable = 0;
        index = 3; data_in = 8'hAA; #10;
        index = 5; data_in = 8'h55; #10;
        index = 1; data_in = 8'hF0; #10;
        enable = 0;
        read_enable = 1;
        index = 3; #10;  
        index = 5; #10;  
        index = 1; #10;  
        read_enable = 0;
        #20;
        $finish;
    end
endmodule