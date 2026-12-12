// hamming74_enc.v : Hamming(7,4) encoder (combinational)
// Bit convention (plan section 4.2): position = index + 1
//   code[0]=p1 code[1]=p2 code[2]=d1=data[0] code[3]=p4
//   code[4]=d2=data[1] code[5]=d3=data[2] code[6]=d4=data[3]
// Core logic (parity equations, code assignment) is written by Gautam in M2.
`timescale 1ns/1ps
`default_nettype none

module hamming74_enc (
    input  wire [3:0] data,
    output wire [6:0] code
);
wire p1,p2,p4;
assign p1=data[0]^data[1]^data[3];
assign p2=data[0]^data[2]^data[3];
assign p4=data[1]^data[2]^data[3];

assign code[0]=p1;
assign code[1]=p2;
assign code[2]=data[0];
assign code[3]=p4;
assign code[4]=data[1];
assign code[5]=data[2];
assign code[6]=data[3];

    

endmodule

`default_nettype wire
