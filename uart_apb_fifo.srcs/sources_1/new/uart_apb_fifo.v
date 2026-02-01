`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.01.2026 22:32:41
// Design Name: 
// Module Name: uart_apb_fifo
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


module uart_apb_top (
    input  wire PCLK,
    input  wire PRESETn,
    input  wire PSEL,
    input  wire PENABLE,
    input  wire PWRITE,
    input  wire [7:0]  PADDR,
    input  wire [31:0] PWDATA,
    output wire [31:0] PRDATA,
    output wire tx,
    input  wire rx,
    output wire irq
);

wire wr_en, rd_en;
wire [7:0] tx_data, rx_data;
wire [15:0] baud_div;
wire tick;
wire tx_busy, rx_ready;
wire [31:0] reg_rdata;

apb_slave_if apb (
    .PCLK(PCLK), .PRESETn(PRESETn),
    .PSEL(PSEL), .PENABLE(PENABLE),
    .PWRITE(PWRITE), .PADDR(PADDR),
    .PWDATA(PWDATA), .reg_rdata(reg_rdata),
    .PRDATA(PRDATA), .wr_en(wr_en),
    .rd_en(rd_en), .PREADY()
);

uart_regs regs (
    .clk(PCLK), .rst(!PRESETn),
    .wr_en(wr_en), .addr(PADDR),
    .wdata(PWDATA), .rx_data(rx_data),
    .tx_data(tx_data), .baud_div(baud_div),
    .rdata(reg_rdata)
);

uart_baud_gen baud (
    .clk(PCLK), .rst(!PRESETn),
    .baud_div(baud_div), .tick(tick)
);

uart_tx txu (
    .clk(PCLK), .rst(!PRESETn),
    .tick(tick), .data_in(tx_data),
    .send(wr_en && PADDR==8'h00),
    .tx(tx), .busy(tx_busy)
);

uart_rx rxu (
    .clk(PCLK), .rst(!PRESETn),
    .tick(tick), .rx(rx),
    .data_out(rx_data),
    .data_ready(rx_ready)
);

uart_interrupt intr (
    .rx_ready(rx_ready),
    .irq(irq)
);

endmodule

