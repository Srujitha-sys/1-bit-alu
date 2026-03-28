// ============================================
// 1-bit ALU - Verilog Implementation
// Operations:
//   op = 3'b000 : AND
//   op = 3'b001 : OR
//   op = 3'b010 : ADD
//   op = 3'b011 : SUBTRACT
//   op = 3'b100 : NOT A
//   op = 3'b101 : XOR
//   op = 3'b110 : NAND
//   op = 3'b111 : NOR
// ============================================

module alu_1bit (
    input  wire a,        // 1-bit input A
    input  wire b,        // 1-bit input B
    input  wire cin,      // Carry-in
    input  wire [2:0] op, // Operation select (3-bit)
    output reg  result,   // 1-bit result
    output reg  cout,     // Carry-out
    output wire zero      // Zero flag (result == 0)
);

    // Zero flag
    assign zero = ~result;

    always @(*) begin
        cout = 1'b0; // default carry-out
        case (op)
            3'b000: begin // AND
                result = a & b;
            end
            3'b001: begin // OR
                result = a | b;
            end
            3'b010: begin // ADD
                result = a ^ b ^ cin;
                cout   = (a & b) | (b & cin) | (a & cin);
            end
            3'b011: begin // SUBTRACT (a - b using 2's complement)
                result = a ^ (~b) ^ cin;
                cout   = (a & ~b) | (~b & cin) | (a & cin);
            end
            3'b100: begin // NOT A
                result = ~a;
            end
            3'b101: begin // XOR
                result = a ^ b;
            end
            3'b110: begin // NAND
                result = ~(a & b);
            end
            3'b111: begin // NOR
                result = ~(a | b);
            end
            default: begin
                result = 1'b0;
                cout   = 1'b0;
            end
        endcase
    end

endmodule
