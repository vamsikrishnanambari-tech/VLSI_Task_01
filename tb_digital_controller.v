`timescale 1ns/1ps
module tb_digital_controller;
    reg clk, reset, enable, input_a, input_b;
    wire output_y;
    integer errors, tests;

    digital_controller dut (
        .clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    initial clk = 1'b0;
    always #5 clk = ~clk; // 10 ns period (simulation convenience)

    task check_case;
        input [31:0] case_id;
        input r, e, a, b, expected;
        begin
            @(negedge clk);
            reset = r;
            enable = e;
            input_a = a;
            input_b = b;
            @(posedge clk);
            #1;
            tests = tests + 1;
            if (output_y !== expected) begin
                errors = errors + 1;
                $display("FAIL: %0s R=%0b E=%0b A=%0b B=%0b expected=%0b observed=%0b",
                         case_id, r, e, a, b, expected, output_y);
            end else begin
                $display("PASS: %0s R=%0b E=%0b A=%0b B=%0b Y=%0b",
                         case_id, r, e, a, b, output_y);
            end
        end
    endtask

    initial begin
        reset = 0; enable = 0; input_a = 0; input_b = 0;
        errors = 0; tests = 0;
        // Test vectors are transcribed from data/practice-data.csv.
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
        $display("----------------------------------------");
        $display("Tests run: %0d", tests);
        $display("Errors: %0d", errors);
        if (errors == 0 && tests == 16)
            $display("ALL 16 TEST CASES PASSED");
        else
            $display("TEST FAILED");
        $finish;
    end
endmodule
