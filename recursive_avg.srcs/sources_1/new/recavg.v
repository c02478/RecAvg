`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/21 23:19:05
// Design Name: 
// Module Name: recavg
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


module recavg#(
    parameter DATA_IN_WIDTH = 16,
    parameter DATA_OUT_WIDTH = 32
)(
    input clk,
    input rst_n,
    input start,
    input [DATA_IN_WIDTH-1:0] data_in_aR, data_in_aI,
    input [DATA_IN_WIDTH-1:0] data_in_bR, data_in_bI,
    input [DATA_IN_WIDTH-1:0] data_in_cR, data_in_cI,
    input [DATA_IN_WIDTH-1:0] data_in_dR, data_in_dI,
    input [DATA_IN_WIDTH-1:0] data_in_eR, data_in_eI,
    input [DATA_IN_WIDTH-1:0] data_in_fR, data_in_fI,
    input [DATA_IN_WIDTH-1:0] data_in_gR, data_in_gI,
    input [DATA_IN_WIDTH-1:0] data_in_hR, data_in_hI,


    output [DATA_OUT_WIDTH-1:0] data_outR0, data_outI0,
    output [DATA_OUT_WIDTH-1:0] data_outR1, data_outI1,
    output [DATA_OUT_WIDTH-1:0] data_outR2, data_outI2,
    output [DATA_OUT_WIDTH-1:0] data_outR3, data_outI3,
    output [DATA_OUT_WIDTH-1:0] data_outR4, data_outI4,
    output [DATA_OUT_WIDTH-1:0] data_outR5, data_outI5,
    output [DATA_OUT_WIDTH-1:0] data_outR6, data_outI6,
    output [DATA_OUT_WIDTH-1:0] data_outR7, data_outI7,
    output finish,
    output load_next
    );

wire [DATA_IN_WIDTH-1:0] data_in_wR, data_in_wI; 
wire [7:0] pe_en;
eight_pe_recavg #(
    .DATA_IN_WIDTH(DATA_IN_WIDTH),
    .DATA_OUT_WIDTH(DATA_OUT_WIDTH)
) pe_inst (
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

    // For simplicity, we can tie data_in_w to zero or some constant value
    .data_in_wR(data_in_wR), 
    .data_in_wI(data_in_wI), 
    .pe_en(pe_en), // Enable all PEs
    .data_outR0(data_outR0), .data_outI0(data_outI0),
    .data_outR1(data_outR1), .data_outI1(data_outI1),
    .data_outR2(data_outR2), .data_outI2(data_outI2),
    .data_outR3(data_outR3), .data_outI3(data_outI3),
    .data_outR4(data_outR4), .data_outI4(data_outI4),
    .data_outR5(data_outR5), .data_outI5(data_outI5),
    .data_outR6(data_outR6), .data_outI6(data_outI6),
    .data_outR7(data_outR7), .data_outI7(data_outI7)
);

ctrl_xxh #(
    .DATA_IN_WIDTH(DATA_IN_WIDTH),
    .DATA_OUT_WIDTH(DATA_OUT_WIDTH)
) ctrl_inst (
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

    // For simplicity, we can tie data_out_w to zero or some constant value
    .data_in_wR(data_in_wR), 
    .data_in_wI(data_in_wI), 
    // We can ignore pe_en and other control signals for this simple test
    .pe_en(pe_en), 
    .finish(finish), 
    .load_next(load_next)
);
endmodule
