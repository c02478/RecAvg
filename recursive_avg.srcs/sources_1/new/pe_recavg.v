`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/15 00:03:00
// Design Name: 
// Module Name: pe_recavg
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


module pe_recavg#(
    parameter DATA_IN_WIDTH = 16,
    parameter DATA_OUT_WIDTH = 32
)(
    input clk,
    input rst_n,
    input en,
    input [DATA_IN_WIDTH-1:0] data_in_aR, data_in_aI,
    input [DATA_IN_WIDTH-1:0] data_in_bR, data_in_bI,
    output reg [DATA_OUT_WIDTH-1:0] data_outR, data_outI
    );

    always @(posedge clk or negedge rst_n)
    begin
        if (!rst_n) begin
            data_outR <= 0;
            data_outI <= 0;
        end 
        else if (en) begin
            data_outR <= data_in_aR * data_in_bR - data_in_aI * data_in_bI; // Real part of product
            data_outI <= data_in_aR * data_in_bI + data_in_aI * data_in_bR; // Imaginary part of product
        end
        else begin
            data_outR <= 0;
            data_outI <= 0;
        end 
    end

endmodule
