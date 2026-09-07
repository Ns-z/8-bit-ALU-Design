module inverter (
    input [7:0] A,
    output reg [7:0] out
);
    always @* begin
        out = ~A;
    end
endmodule

module and_gate (
    input [7:0] A,
    input [7:0] B,
    output reg [7:0] out
);
    always @* begin
        out = A & B;
    end
endmodule

module or_gate (
    input [7:0] A,
    input [7:0] B,
    output reg [7:0] out
);
    always @* begin
        out = A | B;
    end
endmodule

module xor_gate (
    input [7:0] A,
    input [7:0] B,
    output reg [7:0] out
);
    always @* begin
        out = A ^ B;
    end
endmodule

module multiplier (
    input [3:0] A,
    input [3:0] B,
    output reg [7:0] out
);
    always @* begin
        out = A * B;
    end
endmodule

module adder (
    input [7:0] A,
    input [7:0] B,
    output reg [7:0] out
);
    always @* begin
        out = A + B;
    end
endmodule

module subtractor (
    input [7:0] A,
    input [7:0] B,
    output reg [7:0] out
);
    always @* begin
        out = A - B;
    end
endmodule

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

    inverter inv_inst (.A(A), .out(inverter_out));
    and_gate and_inst (.A(A), .B(B), .out(and_gate_out));
    or_gate or_inst (.A(A), .B(B), .out(or_gate_out));
    xor_gate xor_inst (.A(A), .B(B), .out(xor_gate_out));
    multiplier mult_inst (.A(A[3:0]), .B(B[3:0]), .out(multiplier_out));
    adder add_inst (.A(A), .B(B), .out(adder_out));
    subtractor sub_inst (.A(A), .B(B), .out(subtractor_out));

    always @* begin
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
