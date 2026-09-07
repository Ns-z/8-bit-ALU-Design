`timescale 1ns/1ns

module elm451_tb;

  // Inputs
  reg [7:0] A;
  reg [7:0] B;
  reg [2:0] C;

  // Outputs
  wire [7:0] MuxOut;

  // Instantiate the ALU module
  alu1 uut (
    .A(A),
    .B(B),
    .C(C),
    .MuxOut(MuxOut)
  );

  // Clock generation
  reg clk = 0;
  always #5 clk = ~clk;

  // Testbench stimulus
  initial begin
    // Initialize inputs
    A = 8'b10101010;
    B = 8'b01010101;
    C = 3'b000;

    // Apply stimulus
    #10 C = 3'b001; // Test inverter
    #10 C = 3'b010; // Test OR gate
    #10 C = 3'b011; // Test AND gate
    #10 C = 3'b100; // Test XOR gate
    #10 C = 3'b101; // Test multiplier
    #10 C = 3'b110; // Test adder
    #10 C = 3'b111; // Test subtractor

    // Add more test cases as needed

    // Finish simulation after all test cases
    #10 $finish;
  end

endmodule