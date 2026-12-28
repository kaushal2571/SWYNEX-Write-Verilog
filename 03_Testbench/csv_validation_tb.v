
`timescale 1ns / 1ps

module csv_validation_tb;

    reg reset;
    reg enable;
    reg input_a;
    reg input_b;

    wire output_y;

    reg expected_output;

    integer i;
    integer pass_count;
    integer fail_count;

    // Design Under Test
    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        pass_count = 0;
        fail_count = 0;
        $display(" CSV DATA VALIDATION - 16 RECORDS");

        for (i = 0; i < 16; i = i + 1) begin

            reset   = i[3];
            enable  = i[2];
            input_a = i[1];
            input_b = i[0];
            if (i == 7)
                expected_output = 1'b1;
            else
                expected_output = 1'b0;

            #10;

            if (output_y === expected_output) begin

                pass_count = pass_count + 1;

                $display(
                    "T%02d: PASS | R=%b E=%b A=%b B=%b | Expected=%b Observed=%b",
                    i + 1, reset, enable, input_a, input_b,
                    expected_output, output_y
                );

            end
            else begin

                fail_count = fail_count + 1;

                $display(
                    "T%02d: FAIL | R=%b E=%b A=%b B=%b | Expected=%b Observed=%b",
                    i + 1, reset, enable, input_a, input_b,
                    expected_output, output_y
                );

            end

        end
        $display("TOTAL RECORDS : 16");
        $display("PASSED        : %0d", pass_count);
        $display("FAILED        : %0d", fail_count);
        if (pass_count == 16 && fail_count == 0)
            $display("FINAL RESULT: PASS");
        else
            $display("FINAL RESULT: FAIL");
        $finish;

    end

endmodule
