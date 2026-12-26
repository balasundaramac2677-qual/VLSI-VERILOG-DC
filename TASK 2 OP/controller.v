// Digital controller (simulated practice project)
// y = 1 only when reset=0, enable=1, input_a=1 and input_b=1
// Synchronous, active-high reset; registered output
module controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  y
);
    always @(posedge clk) begin
        if (reset)
            y <= 1'b0;
        else
            y <= enable & input_a & input_b;
    end
endmodule
