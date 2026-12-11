// secded_enc.v : SECDED encoder = Hamming(7,4) + overall parity bit p0 in code[7]
// Core logic (instantiating hamming74_enc, overall parity) is written by Gautam in M4.
`timescale 1ns/1ps
`default_nettype none

module secded_enc (
    input  wire [3:0] data,
    output wire [7:0] code
);

    // TODO (Gautam, M4): instantiate hamming74_enc, add overall parity p0

endmodule

`default_nettype wire
