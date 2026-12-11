// tb_hamming74_enc.v : testbench shell for hamming74_enc
// M0: compiles and runs, applies all 16 inputs, prints what comes out.
// M2: Claude turns this into a self-checking testbench (expected table, PASS/FAIL, count).
`timescale 1ns/1ps
`default_nettype none

module tb_hamming74_enc;

    reg  [3:0] data;
    wire [6:0] code;
    integer    i;

    hamming74_enc dut (
        .data (data),
        .code (code)
    );

    initial begin
        $dumpfile("build/tb_hamming74_enc.vcd");
        $dumpvars(0, tb_hamming74_enc);

        for (i = 0; i < 16; i = i + 1) begin
            data = i[3:0];
            #10;
            $display("data = %b  ->  code = %b", data, code);
        end

        $display("tb_hamming74_enc: shell finished (no checks yet, added in M2)");
        $finish;
    end

endmodule

`default_nettype wire
