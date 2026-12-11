// tb_hamming74.v : testbench shell for hamming74_enc -> hamming74_dec
// M0: compiles and runs one clean pass.
// M3: Claude adds error injection (code ^ mask), nested loops and PASS/FAIL summary.
`timescale 1ns/1ps
`default_nettype none

module tb_hamming74;

    reg  [3:0] data;
    wire [6:0] code;
    reg  [6:0] mask;          // error-injection mask, 0 = no error
    wire [6:0] rx_code;
    wire [3:0] data_out;
    wire [2:0] syndrome;
    wire       err_corrected;

    assign rx_code = code ^ mask;

    hamming74_enc enc (
        .data (data),
        .code (code)
    );

    hamming74_dec dec (
        .code_in       (rx_code),
        .data_out      (data_out),
        .syndrome      (syndrome),
        .err_corrected (err_corrected)
    );

    initial begin
        $dumpfile("build/tb_hamming74.vcd");
        $dumpvars(0, tb_hamming74);

        data = 4'b1101;       // worked example, plan section 4.4
        mask = 7'b0000000;
        #10;
        $display("data = %b  code = %b  rx = %b  data_out = %b  syndrome = %b  corrected = %b",
                 data, code, rx_code, data_out, syndrome, err_corrected);

        $display("tb_hamming74: shell finished (no checks yet, added in M3)");
        $finish;
    end

endmodule

`default_nettype wire
