`timescale 1ns/1ps
module controller_tb;
    reg clk = 0;
    reg reset, enable, input_a, input_b;
    wire y;
    reg expected;
    integer i, passed;

    controller dut (.clk(clk), .reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .y(y));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, controller_tb);
    end

    always #5 clk = ~clk;   // 10 ns clock

    // Apply inputs on the falling edge, check after the next rising edge
    task apply(input [3:0] in);
        begin
            @(negedge clk);
            {reset, enable, input_a, input_b} = in;
            @(posedge clk);
            #1;
        end
    endtask

    task report(input [8*24-1:0] name, input exp);
        begin
            $display("%0s: inputs=%b%b%b%b expected=%b observed=%b %0s",
                     name, reset, enable, input_a, input_b, exp, y,
                     (y === exp) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        passed = 0;
        $display("--- All 16 practice cases (reset enable a b) ---");
        for (i = 0; i < 16; i = i + 1) begin
            apply(i[3:0]);
            expected = (i == 7);        // only T08 (0111) gives 1
            if (y === expected) passed = passed + 1;
            report("case", expected);
        end
        $display("%0d/16 passed", passed);

        $display("--- Validation template cases ---");
        apply(4'b0111);  report("V1 normal", 1'b1);
        apply(4'b01x1);  report("V2 missing input_a", 1'bx);
        apply(4'b1111);  report("V3 reset with enable", 1'b0);
        $finish;
    end
endmodule
