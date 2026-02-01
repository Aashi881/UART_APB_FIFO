`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.01.2026 22:34:29
// Design Name: 
// Module Name: uart_regs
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


module uart_regs (
    input  wire        clk,
    input  wire        rst,
    input  wire        wr_en,
    input  wire [7:0]  addr,
    input  wire [31:0] wdata,
    input  wire [7:0]  rx_data,

    output reg  [7:0]  tx_data,
    output reg  [15:0] baud_div,
    output reg  [31:0] rdata
);

always @(posedge clk) begin
    if (rst) begin
        baud_div <= 16'd5;
        tx_data  <= 8'h00;
    end
    else if (wr_en) begin
        case (addr)
            8'h00: tx_data  <= wdata[7:0];
            8'h0C: baud_div <= wdata[15:0];
        endcase
    end
end

always @(*) begin
    case (addr)
        8'h00: rdata = {24'b0, rx_data};
        8'h0C: rdata = {16'b0, baud_div};
        default: rdata = 32'h0;
    endcase
end

endmodule
