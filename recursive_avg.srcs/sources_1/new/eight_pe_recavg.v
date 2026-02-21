`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/15 21:58:34
// Design Name: 
// Module Name: eight_pe_recavg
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


module eight_pe_recavg#(
    parameter DATA_IN_WIDTH = 16,
    parameter DATA_OUT_WIDTH = 32
)(
    input clk,
    input rst_n,
    input [DATA_IN_WIDTH-1:0] data_in_aR, data_in_aI,
    input [DATA_IN_WIDTH-1:0] data_in_bR, data_in_bI,
    input [DATA_IN_WIDTH-1:0] data_in_cR, data_in_cI,
    input [DATA_IN_WIDTH-1:0] data_in_dR, data_in_dI,
    input [DATA_IN_WIDTH-1:0] data_in_eR, data_in_eI,
    input [DATA_IN_WIDTH-1:0] data_in_fR, data_in_fI,
    input [DATA_IN_WIDTH-1:0] data_in_gR, data_in_gI,
    input [DATA_IN_WIDTH-1:0] data_in_hR, data_in_hI,

    input [DATA_IN_WIDTH-1:0] data_in_wR, data_in_wI,
    input [7:0] pe_en, // Enable signals for each PE 
    output [DATA_OUT_WIDTH-1:0] data_outR0, data_outI0,
    output [DATA_OUT_WIDTH-1:0] data_outR1, data_outI1,
    output [DATA_OUT_WIDTH-1:0] data_outR2, data_outI2,
    output [DATA_OUT_WIDTH-1:0] data_outR3, data_outI3,
    output [DATA_OUT_WIDTH-1:0] data_outR4, data_outI4,
    output [DATA_OUT_WIDTH-1:0] data_outR5, data_outI5,
    output [DATA_OUT_WIDTH-1:0] data_outR6, data_outI6,
    output [DATA_OUT_WIDTH-1:0] data_outR7, data_outI7
    );

wire [DATA_IN_WIDTH-1:0] data_in_R[7:0];
wire [DATA_IN_WIDTH-1:0] data_in_I[7:0];
wire [DATA_OUT_WIDTH-1:0] data_outR[7:0];
wire [DATA_OUT_WIDTH-1:0] data_outI[7:0];
assign data_in_R[0] = data_in_aR; assign data_in_I[0] = data_in_aI;
assign data_in_R[1] = data_in_bR; assign data_in_I[1] = data_in_bI;
assign data_in_R[2] = data_in_cR; assign data_in_I[2] = data_in_cI;
assign data_in_R[3] = data_in_dR; assign data_in_I[3] = data_in_dI;
assign data_in_R[4] = data_in_eR; assign data_in_I[4] = data_in_eI;
assign data_in_R[5] = data_in_fR; assign data_in_I[5] = data_in_fI;
assign data_in_R[6] = data_in_gR; assign data_in_I[6] = data_in_gI;
assign data_in_R[7] = data_in_hR; assign data_in_I[7] = data_in_hI;
assign data_outR0 = data_outR[0]; assign data_outI0 = data_outI[0];
assign data_outR1 = data_outR[1]; assign data_outI1 = data_outI[1];
assign data_outR2 = data_outR[2]; assign data_outI2 = data_outI[2];
assign data_outR3 = data_outR[3]; assign data_outI3 = data_outI[3];
assign data_outR4 = data_outR[4]; assign data_outI4 = data_outI[4];
assign data_outR5 = data_outR[5]; assign data_outI5 = data_outI[5];
assign data_outR6 = data_outR[6]; assign data_outI6 = data_outI[6];
assign data_outR7 = data_outR[7]; assign data_outI7 = data_outI[7];

genvar i;
generate for (i = 0; i < 8; i = i + 1) begin : pe_gen
    pe_recavg #(
        .DATA_IN_WIDTH(DATA_IN_WIDTH),
        .DATA_OUT_WIDTH(DATA_OUT_WIDTH)
    ) pe_inst (
        .clk(clk),
        .rst_n(rst_n),
        .en(pe_en[i]), // Enable each PE based on pe_en signal
        .data_in_aR(data_in_R[i]), .data_in_aI(data_in_I[i]),
        .data_in_bR(data_in_wR), .data_in_bI(data_in_wI), // Using same input for both a and b for demonstration
        .data_outR(data_outR[i]), .data_outI(data_outI[i])
    );
end 
endgenerate




endmodule
