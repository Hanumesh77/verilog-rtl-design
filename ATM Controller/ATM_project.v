`timescale 1ns / 1ps

module ATM_project(
    input clk,
    input reset,
    input card_insert,
    input [1:0] transaction_option,
    input [15:0] pin,
    input [3:0] key,
    input [15:0] amount,
    input [15:0] deposit,
    input cancel,
    output reg [15:0] balance,
    output reg [15:0] withdraw_limit,
    output reg key_done,
    output reg card_ok,
    output reg pin_ok,
    output reg transaction_completed,
    output reg [1:0] warning,
    output reg [31:0] timing,
    output reg [1:0] transaction_code
);

    reg [1:0] pin_count;
    reg pin_ready;
    reg [1:0] pin_attempts;
    reg [15:0] pin_entered;
    reg key_processed;

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            balance <= 16'h5000;
            withdraw_limit <= 16'h3000;
            transaction_completed <= 0;
            warning <= 2'b00;
            timing <= 0;
            card_ok <= 0;
            pin_ok <= 0;
            key_done <= 0;
            pin_count <= 0;
            pin_ready <= 0;
            pin_attempts <= 0;
            pin_entered <= 0;
            transaction_code <= 0;
            key_processed <= 0;
        end else begin
            timing <= timing + 1;

            if (card_insert) begin
                card_ok <= 1;
                transaction_code <= transaction_option;
                transaction_completed <= 0;
            end else if (cancel) begin
                card_ok <= 0;
            end

            if (card_ok && !pin_ok && !pin_ready) begin
                if (key != 4'h0 && !key_processed) begin
                    case(pin_count)
                        2'b00: pin_entered[15:12] <= key;
                        2'b01: pin_entered[11:8]  <= key;
                        2'b10: pin_entered[7:4]   <= key;
                        2'b11: begin
                            pin_entered[3:0] <= key;
                            pin_ready <= 1;
                        end
                    endcase
                    pin_count <= pin_count + 1;
                    key_done <= 1;
                    key_processed <= 1;
                end else if (key == 4'h0) begin
                    key_done <= 0;
                    key_processed <= 0;
                end else begin
                    key_done <= 0;
                end
            end

            if (pin_ready) begin
                if (pin_entered == pin) begin
                    pin_ok <= 1;
                    pin_attempts <= 0;
                    warning <= 2'b00;
                end else begin
                    pin_attempts <= pin_attempts + 1;
                    warning <= 2'b01;
                    if (pin_attempts >= 2) warning <= 2'b11;
                end
                pin_ready <= 0;
                pin_count <= 0;
            end

            if (card_ok && pin_ok && !transaction_completed) begin
                case(transaction_code)
                    2'b00: begin
                        if (amount <= withdraw_limit && amount <= balance) begin
                            balance <= balance - amount;
                            transaction_completed <= 1;
                        end else warning <= 2'b10;
                    end
                    2'b01: begin
                        balance <= balance + deposit;
                        transaction_completed <= 1;
                    end
                    2'b10: transaction_completed <= 1;
                endcase
            end
        end
    end
endmodule