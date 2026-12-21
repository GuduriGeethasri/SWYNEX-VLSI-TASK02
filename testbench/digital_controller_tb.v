module digital_controller_tb;
reg reset;
reg enable;
reg input_a;
reg input_b;
wire output_y;
digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);
initial begin
    $display("Digital Controller Verification");
    $display("--------------------------------");
    $display("Reset Enable A B | Expected | Observed");

    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("  0      1    1 1 |    1     |    %b", output_y);
  
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bx;
    #10;
    $display("  0      1    1 X |    X     |    %b", output_y);
  
    reset = 1'bx;
    enable = 1;
    input_a = 1;
    input_b = 1;
    #10;
    $display("  X      1    1 1 |    X     |    %b", output_y);
  
    $display("--------------------------------");
    $display("Verification completed.");
    $finish;
end
endmodule
