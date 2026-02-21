`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2026/02/15 21:53:38
// Design Name: 
// Module Name: usertype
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

package usertype;


// struct declaration for input and output


typedef struct packed{
	logic ovf;
	logic [7:0] result;
}data_t;
endpackage