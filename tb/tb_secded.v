// tb_secded.v : testbench shell for secded_enc -> secded_dec
// M0: compiles and runs one clean pass.
// M4: Claude adds clean, 8 single-error and 28 double-error cases per data value (592 total).
`timescale 1ns/1ps
`default_nettype none

module tb_secded;

    reg  [3:0] data;
    wire [7:0] code;
    reg  [7:0] mask;          // error-injection mask, 0 = no error
    wire [7:0] rx_code;
    wire [3:0] data_out;
    wire       single_err;
    wire       double_err;

    assign rx_code = code ^ mask;

    secded_enc enc (
        .data (data),
        .code (code)
    );

    secded_dec dec (
        .code_in    (rx_code),
        .data_out   (data_out),
        .single_err (single_err),
        .double_err (double_err)
    );

    initial begin
        $dumpfile("build/tb_secded.vcd");
        $dumpvars(0, tb_secded);

        data = 4'b1101;
        mask = 8'b00000000;
        #10;
        $display("data = %b  code = %b  rx = %b  data_out = %b  single = %b  double = %b",
                 data, code, rx_code, data_out, single_err, double_err);

        $display("tb_secded: shell finished (no checks yet, added in M4)");
        $finish;
    end

endmodule

`default_nettype wire
