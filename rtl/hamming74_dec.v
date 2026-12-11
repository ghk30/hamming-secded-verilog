// hamming74_dec.v : Hamming(7,4) decoder, corrects any 1-bit error (combinational)
// syndrome = {c4, c2, c1}; non-zero syndrome = position of the flipped bit.
// Core logic (syndrome, correction, err_corrected) is written by Gautam in M3.
`timescale 1ns/1ps
`default_nettype none

module hamming74_dec (
    input  wire [6:0] code_in,
    output wire [3:0] data_out,
    output wire [2:0] syndrome,
    output wire       err_corrected
);

    // TODO (Gautam, M3): syndrome, bit correction, data extraction, err_corrected

endmodule

`default_nettype wire
