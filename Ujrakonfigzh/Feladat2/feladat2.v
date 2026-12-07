module feladat2(
    input wire clk,
    input wire [3:0] SW,
    output wire [7:0] LED
);
    feladat1 rom(
        .clk(clk),
        .addr(SW),
        .data(LED)
    );
endmodule
