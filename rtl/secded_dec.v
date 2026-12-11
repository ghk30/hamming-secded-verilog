// secded_dec.v : SECDED decoder, corrects 1 error and flags 2 errors (combinational)
// Decision table: plan section 4.3.
// Core logic (syndrome, overall parity check, decision logic) is written by Gautam in M4.
`timescale 1ns/1ps
`default_nettype none

module secded_dec (
    input  wire [7:0] code_in,
    output wire [3:0] data_out,
    output wire       single_err,
    output wire       double_err
);

    // TODO (Gautam, M4): syndrome, overall parity, section 4.3 decision logic

endmodule

`default_nettype wire
