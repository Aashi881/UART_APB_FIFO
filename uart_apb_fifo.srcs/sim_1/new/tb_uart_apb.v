`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 29.01.2026 22:37:23
// Design Name: 
// Module Name: tb_uart_apb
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


module tb_uart_apb;

reg PCLK = 0;
always #5 PCLK = ~PCLK;

reg PRESETn;
reg PSEL, PENABLE, PWRITE;
reg [7:0] PADDR;
reg [31:0] PWDATA;
wire [31:0] PRDATA;
wire tx, rx, irq;

assign rx = tx;

uart_apb_top dut (
    .PCLK(PCLK), .PRESETn(PRESETn),
    .PSEL(PSEL), .PENABLE(PENABLE),
    .PWRITE(PWRITE), .PADDR(PADDR),
    .PWDATA(PWDATA), .PRDATA(PRDATA),
    .tx(tx), .rx(rx), .irq(irq)
);

initial begin
    PRESETn = 0;
    PSEL = 0; PENABLE = 0; PWRITE = 0;
    #20 PRESETn = 1;

    // APB WRITE DATA
    #10 PSEL = 1; PWRITE = 1; PADDR = 8'h00; PWDATA = 32'h55;
    #10 PENABLE = 1;
    #10 PSEL = 0; PENABLE = 0;

    #1000 $finish;
end

endmodule

