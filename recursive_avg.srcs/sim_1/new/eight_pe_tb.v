`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/17 23:15:48
// Design Name: 
// Module Name: eight_pe_tb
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


module eight_pe_tb;
parameter DATA_IN_WIDTH = 16;
parameter DATA_OUT_WIDTH = 32;
reg clk;
reg rst_n;
reg [DATA_IN_WIDTH-1:0] data_in_aR, data_in_aI
    , data_in_bR, data_in_bI
    , data_in_cR, data_in_cI
    , data_in_dR, data_in_dI
    , data_in_eR, data_in_eI
    , data_in_fR, data_in_fI
    , data_in_gR, data_in_gI
    , data_in_hR, data_in_hI
    ;
reg [DATA_IN_WIDTH-1:0] data_in_wR, data_in_wI;
reg [7:0] pe_en;
wire [DATA_OUT_WIDTH-1:0] data_outR0, data_outI0;
wire [DATA_OUT_WIDTH-1:0] data_outR1, data_outI1;
wire [DATA_OUT_WIDTH-1:0] data_outR2, data_outI2;
wire [DATA_OUT_WIDTH-1:0] data_outR3, data_outI3;
wire [DATA_OUT_WIDTH-1:0] data_outR4, data_outI4;
wire [DATA_OUT_WIDTH-1:0] data_outR5, data_outI5;
wire [DATA_OUT_WIDTH-1:0] data_outR6, data_outI6;
wire [DATA_OUT_WIDTH-1:0] data_outR7, data_outI7;

eight_pe_recavg #(
    .DATA_IN_WIDTH(DATA_IN_WIDTH),
    .DATA_OUT_WIDTH(DATA_OUT_WIDTH)
) uut (
    .clk(clk),
    .rst_n(rst_n),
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
    .data_outR0(data_outR0), .data_outI0(data_outI0),
    .data_outR1(data_outR1), .data_outI1(data_outI1),
    .data_outR2(data_outR2), .data_outI2(data_outI2),
    .data_outR3(data_outR3), .data_outI3(data_outI3),
    .data_outR4(data_outR4), .data_outI4(data_outI4),
    .data_outR5(data_outR5), .data_outI5(data_outI5),
    .data_outR6(data_outR6), .data_outI6(data_outI6),
    .data_outR7(data_outR7), .data_outI7(data_outI7)
);
always #5 clk = ~clk;

initial begin
    clk = 0;
    rst_n = 0;
    pe_en = 0;
    data_in_aR = 16'h0000; data_in_aI = 16'h0000;
    data_in_bR = 16'h0000; data_in_bI = 16'h0000;
    data_in_cR = 16'h0000; data_in_cI = 16'h0000;
    data_in_dR = 16'h0000; data_in_dI = 16'h0000;
    data_in_eR = 16'h0000; data_in_eI = 16'h0000;
    data_in_fR = 16'h0000; data_in_fI = 16'h0000;
    data_in_gR = 16'h0000; data_in_gI = 16'h0000;
    data_in_hR = 16'h0000; data_in_hI = 16'h0000;
    data_in_wR = 16'h0000; data_in_wI = 16'h0000;
    #200;
    rst_n = 1; // Release reset after some time
    data_in_aR = 16'h0001; data_in_aI = 16'h0002;
    data_in_bR = 16'h0003; data_in_bI = 16'h0004;
    data_in_cR = 16'h0005; data_in_cI = 16'h0006;
    data_in_dR = 16'h0007; data_in_dI = 16'h0008;
    data_in_eR = 16'h0009; data_in_eI = 16'h000A;
    data_in_fR = 16'h000B; data_in_fI = 16'h000C;
    data_in_gR = 16'h000D; data_in_gI = 16'h000E;
    data_in_hR = 16'h000F; data_in_hI = 16'h0010;
    data_in_wR = 16'h0011; data_in_wI = 16'h0012;
    pe_en = 8'b11111111; // Enable all PEs
    #200;
    $finish;
end
endmodule
