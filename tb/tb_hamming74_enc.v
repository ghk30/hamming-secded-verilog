// tb_hamming74_enc.v : self-checking testbench for hamming74_enc
// Applies all 16 data values and compares the encoder output with a
// hand-checked table of expected codewords. Prints FAIL for every
// mismatch and a final PASS/FAIL count.
`timescale 1ns/1ps
`default_nettype none

module tb_hamming74_enc;

    reg  [3:0] data;               // input we drive into the encoder
    wire [6:0] code;               // output we read back
    reg  [6:0] expected [0:15];    // table: expected[d] = correct codeword for data d
    integer    i;
    integer    pass_count;
    integer    fail_count;

    // the design under test (DUT)
    hamming74_enc dut (
        .data (data),
        .code (code)
    );

    initial begin
        $dumpfile("build/tb_hamming74_enc.vcd");
        $dumpvars(0, tb_hamming74_enc);

        // Expected codewords, printed as code[6]..code[0] (room 7 on the left, room 1 on the right).
        // Worked out by hand from the camera rules, not from the Verilog.
        expected[ 0] = 7'b0000000;
        expected[ 1] = 7'b0000111;
        expected[ 2] = 7'b0011001;
        expected[ 3] = 7'b0011110;
        expected[ 4] = 7'b0101010;
        expected[ 5] = 7'b0101101;
        expected[ 6] = 7'b0110011;
        expected[ 7] = 7'b0110100;
        expected[ 8] = 7'b1001011;
        expected[ 9] = 7'b1001100;
        expected[10] = 7'b1010010;
        expected[11] = 7'b1010101;
        expected[12] = 7'b1100001;
        expected[13] = 7'b1100110;   // plan section 4.4 worked example
        expected[14] = 7'b1111000;
        expected[15] = 7'b1111111;

        pass_count = 0;
        fail_count = 0;

        for (i = 0; i < 16; i = i + 1) begin
            data = i[3:0];
            #10;                                   // let the outputs settle
            if (code !== expected[i]) begin
                $display("FAIL: data = %b  code = %b  expected = %b", data, code, expected[i]);
                fail_count = fail_count + 1;
            end else begin
                pass_count = pass_count + 1;
            end
        end

        $display("tb_hamming74_enc: %0d / 16 PASS, %0d FAIL", pass_count, fail_count);
        if (fail_count == 0) $display("ALL TESTS PASSED");
        $finish;
    end

endmodule

`default_nettype wire
