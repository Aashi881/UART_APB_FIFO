`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.01.2026 22:40:55
// Design Name: 
// Module Name: uart_rx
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


module uart_rx (
    input  wire clk,
    input  wire rst,
    input  wire tick,
    input  wire rx,
    output reg  [7:0] data_out,
    output reg  data_ready
);

reg [3:0] bit_cnt;
reg [7:0] shift;

always @(posedge clk) begin
    if (rst) begin
        bit_cnt <= 0;
        data_ready <= 0;
    end
    else if (tick) begin
        if (bit_cnt == 0 && rx == 0)
            bit_cnt <= 1;
        else if (bit_cnt >= 1 && bit_cnt <= 8) begin
            shift <= {rx, shift[7:1]};
            bit_cnt <= bit_cnt + 1;
        end
        else if (bit_cnt == 9) begin
            data_out <= shift;
            data_ready <= 1;
            bit_cnt <= 0;
        end
    end
end

endmodule
