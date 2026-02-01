`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.01.2026 22:35:39
// Design Name: 
// Module Name: uart_tx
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


module uart_tx (
    input  wire clk,
    input  wire rst,
    input  wire tick,
    input  wire [7:0] data_in,
    input  wire send,
    output reg  tx,
    output reg  busy
);

reg [9:0] shift;
reg [3:0] bit_cnt;

always @(posedge clk) begin
    if (rst) begin
        tx <= 1'b1;
        busy <= 0;
        bit_cnt <= 0;
    end
    else if (send && !busy) begin
        shift <= {1'b1, data_in, 1'b0};
        busy <= 1;
        bit_cnt <= 0;
    end
    else if (tick && busy) begin
        tx <= shift[0];
        shift <= shift >> 1;
        bit_cnt <= bit_cnt + 1;
        if (bit_cnt == 9)
            busy <= 0;
    end
end

endmodule
