`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/16 02:35:37
// Design Name: 
// Module Name: ctrl_xxh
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


module ctrl_xxh#(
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

    output reg [DATA_IN_WIDTH-1:0] data_in_wR, data_in_wI,
    output [7:0] pe_en, // Enable signals for each PE
    output finish,
    output load_next // Signal to load next set of data
    );
localparam IDLE = 3'b0;
localparam COMPUTE = 3'b001;
localparam LOAD = 3'b010;
localparam DONE = 3'b011;
reg [2:0] state, next_state;

reg [2:0] small_cnt; // Counter for 8 PEs
reg [8:0] large_cnt; // Counter for 257 groups of freq.

assign pe_en = (state == COMPUTE) ? 8'b11111111 : 8'b0; // Enable all PEs during COMPUTE
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        state <= 0;
    else
        state <= next_state;
end
always @(*) begin
    case (state)
        IDLE: begin
            if (start)
                next_state = LOAD;
            else
                next_state = IDLE;
        end        
        COMPUTE: begin
            next_state = (small_cnt == 7) ? LOAD : COMPUTE;
        end
        LOAD: begin
            next_state = (large_cnt == 257) ? DONE : COMPUTE;
        end
        DONE: begin
            next_state = IDLE; // Return to IDLE or stay in DONE based on design choice
        end
        default: begin
            next_state = IDLE;
        end
    endcase
end
assign finish = (state == DONE);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        small_cnt <= 0;
        large_cnt <= 0;
    end 
    else if (state == COMPUTE) begin
        small_cnt <= small_cnt + 1;
    end
    else if (state == LOAD) begin
        small_cnt <= 0; // Reset small counter for next round
        large_cnt <= large_cnt + 1; // Increment large counter after each group of 8 PEs
    end
    else begin
        small_cnt <= 0;
        large_cnt <= 0;
    end 
end
assign load_next = (small_cnt == 7 && large_cnt!=257);
always @(*) begin
    case (small_cnt)
        0: begin
            data_in_wR = data_in_aR;
            data_in_wI = data_in_aI;
        end
        1: begin
            data_in_wR = data_in_bR;
            data_in_wI = data_in_bI;
        end
        2: begin
            data_in_wR = data_in_cR;
            data_in_wI = data_in_cI;
        end
        3: begin
            data_in_wR = data_in_dR;
            data_in_wI = data_in_dI;
        end
        4: begin
            data_in_wR = data_in_eR;
            data_in_wI = data_in_eI;
        end
        5: begin
            data_in_wR = data_in_fR;
            data_in_wI = data_in_fI;
        end
        6: begin
            data_in_wR = data_in_gR;
            data_in_wI = data_in_gI;
        end
        7: begin
            data_in_wR = data_in_hR;
            data_in_wI = data_in_hI;
        end
        default: begin
            data_in_wR = 0;
            data_in_wI = 0;
        end
    endcase
end
    
endmodule
