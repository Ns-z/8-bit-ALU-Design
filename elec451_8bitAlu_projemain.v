module elm452 (
    input [7:0] A,
    input [7:0] B,
    input [2:0] C,
    output reg [7:0] MuxOut
);


wire [7:0] inverter_out;
wire [7:0] and_gate_out;
wire [7:0] or_gate_out;
wire [7:0] xor_gate_out;
wire [7:0] multiplier_out;
wire [7:0] adder_out;
wire [7:0] subtractor_out;

assign inverter_out = ~A;
assign and_gate_out = A & B;
assign or_gate_out = A | B;
assign xor_gate_out = A ^ B;
assign multiplier_out = A[3:0] * B[3:0];
assign adder_out = A + B;
assign subtractor_out = A - B;

always @*
begin
    case (C)
        3'b000: MuxOut = inverter_out;
        3'b001: MuxOut = 8'h00; // Ground
        3'b010: MuxOut = or_gate_out;
        3'b011: MuxOut = and_gate_out;
        3'b100: MuxOut = xor_gate_out;
        3'b101: MuxOut = multiplier_out;
        3'b110: MuxOut = adder_out;
        3'b111: MuxOut = subtractor_out;
        default: MuxOut = 8'h00; // Default to ground
    endcase
end

endmodule
