`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.01.2026 22:33:52
// Design Name: 
// Module Name: apb_slave_if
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


module apb_slave_if (
    input  wire        PCLK,
    input  wire        PRESETn,
    input  wire        PSEL,
    input  wire        PENABLE,
    input  wire        PWRITE,
    input  wire [7:0]  PADDR,
    input  wire [31:0] PWDATA,
    input  wire [31:0] reg_rdata,

    output reg  [31:0] PRDATA,
    output wire        wr_en,
    output wire        rd_en,
    output wire        PREADY
);

assign PREADY = 1'b1;
assign wr_en  = PSEL & PENABLE & PWRITE;
assign rd_en  = PSEL & PENABLE & ~PWRITE;

always @(*) begin
    if (rd_en)
        PRDATA = reg_rdata;
    else
        PRDATA = 32'h0;
end

endmodule


