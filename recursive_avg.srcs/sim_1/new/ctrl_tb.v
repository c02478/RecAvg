`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/20 20:30:13
// Design Name: 
// Module Name: ctrl_tb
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


module ctrl_tb;
reg clk;
reg rst_n;
reg start;
reg [15:0] data_in_aR, data_in_aI;
reg [15:0] data_in_bR, data_in_bI;
reg [15:0] data_in_cR, data_in_cI;
reg [15:0] data_in_dR, data_in_dI;
reg [15:0] data_in_eR, data_in_eI;
reg [15:0] data_in_fR, data_in_fI;
reg [15:0] data_in_gR, data_in_gI;
reg [15:0] data_in_hR, data_in_hI;
wire [15:0] data_in_wR, data_in_wI;
wire [7:0] pe_en;
wire finish;
wire load_next;

ctrl_xxh #(
    .DATA_IN_WIDTH(16),
    .DATA_OUT_WIDTH(32)
) uut (
    .clk(clk),
    .rst_n(rst_n),
    .start(start),
    .data_in_aR(data_in_aR), .data_in_aI(data_in_aI),
    .data_in_bR(data_in_bR), .data_in_bI(data_in_bI),
    .data_in_cR(data_in_cR), .data_in_cI(data_in_cI),
    .data_in_dR(data_in_dR), .data_in_dI(data_in_dI),
    .data_in_eR(data_in_eR), .data_in_eI(data_in_eI),
    .data_in_fR(data_in_fR), .data_in_fI(data_in_fI),
    .data_in_gR(data_in_gR), .data_in_gI(data_in_gI),
    .data_in_hR(data_in_hR), .data_in_hI(data_in_hI),

    .data_in_wR(data_in_wR), .data_in_wI(data_in_wI),
    .pe_en(pe_en),
    .finish(finish),
    .load_next(load_next)
);

always #5 clk = ~clk;
initial begin
    clk = 0;
    rst_n = 0;
    start = 0;
    data_in_aR = 16'h0001; data_in_aI = 16'h0002;
    data_in_bR = 16'h0003; data_in_bI = 16'h0004;
    data_in_cR = 16'h0005; data_in_cI = 16'h0006;
    data_in_dR = 16'h0007; data_in_dI = 16'h0008;
    data_in_eR = 16'h0009; data_in_eI = 16'h000A;
    data_in_fR = 16'h000B; data_in_fI = 16'h000C;
    data_in_gR = 16'h000D; data_in_gI = 16'h000E;
    data_in_hR = 16'h000F; data_in_hI = 16'h0010;

    #20 rst_n = 1;
    #10 start = 1;
    #10 start = 0;

    #40000 $finish;
end
endmodule
