`timescale 1ns/1ps
module tb_digital_controller;
    reg reset, enable, input_a, input_b;
    wire controller_out;
    integer passed = 0;
    integer failed = 0;

    digital_controller dut (
        .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b),
        .controller_out(controller_out)
    );

    task check_case;
        input [23:0] case_id;
        input reset_i, enable_i, a_i, b_i, expected_i;
        begin
            reset = reset_i;
            enable = enable_i;
            input_a = a_i;
            input_b = b_i;
            #1;
            if (controller_out === expected_i) begin
                $display("PASS %0s reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         case_id, reset, enable, input_a, input_b, expected_i, controller_out);
                passed = passed + 1;
            end else begin
                $display("FAIL %0s reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         case_id, reset, enable, input_a, input_b, expected_i, controller_out);
                failed = failed + 1;
            end
        end
    endtask

    initial begin
        $display("Digital Controller validation started");
        check_case("T01", 1'b0, 1'b0, 1'b0, 1'b0, 1'b0);
        check_case("T02", 1'b0, 1'b0, 1'b0, 1'b1, 1'b0);
        check_case("T03", 1'b0, 1'b0, 1'b1, 1'b0, 1'b0);
        check_case("T04", 1'b0, 1'b0, 1'b1, 1'b1, 1'b0);
        check_case("T05", 1'b0, 1'b1, 1'b0, 1'b0, 1'b0);
        check_case("T06", 1'b0, 1'b1, 1'b0, 1'b1, 1'b0);
        check_case("T07", 1'b0, 1'b1, 1'b1, 1'b0, 1'b0);
        check_case("T08", 1'b0, 1'b1, 1'b1, 1'b1, 1'b1);
        check_case("T09", 1'b1, 1'b0, 1'b0, 1'b0, 1'b0);
        check_case("T10", 1'b1, 1'b0, 1'b0, 1'b1, 1'b0);
        check_case("T11", 1'b1, 1'b0, 1'b1, 1'b0, 1'b0);
        check_case("T12", 1'b1, 1'b0, 1'b1, 1'b1, 1'b0);
        check_case("T13", 1'b1, 1'b1, 1'b0, 1'b0, 1'b0);
        check_case("T14", 1'b1, 1'b1, 1'b0, 1'b1, 1'b0);
        check_case("T15", 1'b1, 1'b1, 1'b1, 1'b0, 1'b0);
        check_case("T16", 1'b1, 1'b1, 1'b1, 1'b1, 1'b0);
        $display("SUMMARY: passed=%0d failed=%0d total=%0d", passed, failed, passed+failed);
        if (failed == 0) $display("RESULT: ALL TESTS PASSED");
        else $display("RESULT: VALIDATION FAILED");
        $finish;
    end
endmodule
