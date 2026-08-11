`timescale 1ns/1ps

module full_subtractor_tb;

reg A, B, Bin;
wire Difference, Borrow;

// Instantiate the DUT
full_subtractor uut (
    .A(A),
    .B(B),
    .Bin(Bin),
    .Difference(Difference),
    .Borrow(Borrow)
);

initial begin
    $display("------------------------------------------");
    $display(" Time | A B Bin | Difference Borrow");
    $display("------------------------------------------");

    A=0; B=0; Bin=0; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    A=0; B=0; Bin=1; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    A=0; B=1; Bin=0; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    A=0; B=1; Bin=1; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    A=1; B=0; Bin=0; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    A=1; B=0; Bin=1; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    A=1; B=1; Bin=0; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    A=1; B=1; Bin=1; #10;
    $display("%4t | %b %b  %b  |     %b         %b", $time, A, B, Bin, Difference, Borrow);

    $display("------------------------------------------");
    $finish;
end

endmodule