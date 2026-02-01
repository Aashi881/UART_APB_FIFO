`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.01.2026 22:35:06
// Design Name: 
// Module Name: uart_baud_gen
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


module uart_baud_gen (
    input  wire clk,
    input  wire rst,
    input  wire [15:0] baud_div,
    output reg  tick
);

reg [15:0] cnt;

always @(posedge clk) begin
    if (rst) begin
        cnt  <= 0;
        tick <= 0;
    end else if (cnt == baud_div) begin
        cnt  <= 0;
        tick <= 1;
    end else begin
        cnt  <= cnt + 1;
        tick <= 0;
    end
end

endmodule
