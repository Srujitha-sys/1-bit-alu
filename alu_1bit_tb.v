// ============================================
// Testbench for 1-bit ALU
// ============================================

`timescale 1ns/1ps

module alu_1bit_tb;

    reg  a, b, cin;
    reg  [2:0] op;
    wire result, cout, zero;

    // Instantiate the ALU
    alu_1bit uut (
        .a(a),
        .b(b),
        .cin(cin),
        .op(op),
        .result(result),
        .cout(cout),
        .zero(zero)
    );

    task apply_test;
        input ta, tb, tcin;
        input [2:0] top;
        input [63:0] delay;
        begin
            a = ta; b = tb; cin = tcin; op = top;
            #delay;
        end
    endtask

    initial begin
        $dumpfile("alu_1bit_tb.vcd");
        $dumpvars(0, alu_1bit_tb);

        $display("===========================================");
        $display("         1-bit ALU Testbench");
        $display("===========================================");
        $display("Time | A B Cin | Op  | Result Cout Zero | Operation");
        $display("-----|---------|-----|------------------|----------");

        // AND tests
        apply_test(0,0,0,3'b000,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | AND", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,0,0,3'b000,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | AND", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,1,0,3'b000,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | AND", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        // OR tests
        apply_test(0,0,0,3'b001,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | OR",  $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,0,0,3'b001,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | OR",  $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(0,1,0,3'b001,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | OR",  $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        // ADD tests
        apply_test(0,0,0,3'b010,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | ADD", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,0,0,3'b010,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | ADD", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,1,0,3'b010,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | ADD", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,1,1,3'b010,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | ADD", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        // SUBTRACT tests
        apply_test(1,0,1,3'b011,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | SUB", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,1,1,3'b011,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | SUB", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        // NOT A
        apply_test(0,0,0,3'b100,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | NOT A",$time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,0,0,3'b100,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | NOT A",$time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        // XOR
        apply_test(0,0,0,3'b101,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | XOR", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,1,0,3'b101,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | XOR", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,0,0,3'b101,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | XOR", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        // NAND
        apply_test(1,1,0,3'b110,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | NAND",$time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,0,0,3'b110,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | NAND",$time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        // NOR
        apply_test(0,0,0,3'b111,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | NOR", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);
        apply_test(1,0,0,3'b111,10); $display("%4t | %b %b  %b  | %b%b%b | %b      %b    %b    | NOR", $time,a,b,cin,op[2],op[1],op[0],result,cout,zero);

        $display("===========================================");
        $display("         Simulation Complete!");
        $display("===========================================");
        $finish;
    end

endmodule
