// Digital Controller - synthesizable combinational logic
// Function derived from supplied practice-data.csv.
// Active output only when reset=0, enable=1, input_a=1 and input_b=1.
module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire controller_out
);
    assign controller_out = (~reset) & enable & input_a & input_b;
endmodule
