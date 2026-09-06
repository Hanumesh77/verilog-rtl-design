`timescale 1ns / 1ps

module ATM_project_tb;
    reg clk, reset, card_insert, cancel;
    reg [1:0] transaction_option;
    reg [15:0] pin, amount, deposit;
    reg [3:0] key;

    wire [15:0] balance;
    wire key_done, card_ok, pin_ok, transaction_completed;
    wire [1:0] warning;

    ATM_project uut (
        .clk(clk), .reset(reset), .card_insert(card_insert), 
        .transaction_option(transaction_option), .pin(pin), 
        .key(key), .amount(amount), .deposit(deposit), 
        .cancel(cancel), .balance(balance), .key_done(key_done),
        .card_ok(card_ok), .pin_ok(pin_ok), 
        .transaction_completed(transaction_completed), .warning(warning)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; reset = 1; card_insert = 0; key = 0; 
        pin = 16'h1234; amount = 0; deposit = 0; cancel = 0;
        #20 reset = 0; #10;

        card_insert = 1; transaction_option = 2'b10;
        #10 card_insert = 0;

        key = 4'h1; 
        wait(key_done == 1);
        #10 key = 4'h0;
        #20;

        key = 4'h2;
        wait(key_done == 1);
        #10 key = 4'h0;
        #20;

        key = 4'h3;
        wait(key_done == 1);
        #10 key = 4'h0;
        #20;

        key = 4'h4;
        wait(key_done == 1);
        #10 key = 4'h0;
        #20;

        wait(pin_ok == 1);
        $display("PIN Verified. Current Balance: %h", balance);
        
        wait(transaction_completed == 1);
        $display("Transaction Finished.");
        
        #100;
        $finish;
    end
endmodule