
`timescale 1ns / 1ps

module digital_controller_tb;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire output_y;
    digital_controller DUT (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin

        $display(" DIGITAL CONTROLLER VERIFICATION");
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1;

        #10;

        if (output_y === 1'b1)
            $display("T01: PASS | Expected=1 Observed=%b", output_y);
        else
            $display("T01: FAIL | Expected=1 Observed=%b", output_y);

        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;

        #10;

        if (output_y === 1'bx)
            $display("T02: PASS | Expected=X Observed=%b", output_y);
        else
            $display("T02: FAIL | Expected=X Observed=%b", output_y);

        reset = 0;
        enable = 1;
        input_a = 1'bz;
        input_b = 1;

        #10;

        if (output_y === 1'bx)
            $display("T03: PASS | Expected=X Observed=%b", output_y);
        else
            $display("T03: FAIL | Expected=X Observed=%b", output_y);

        $display(" VERIFICATION COMPLETED");

        $finish;

    end

endmodule
