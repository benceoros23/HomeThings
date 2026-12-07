module feladat1(
    input wire clk,
    input wire [3:0] addr,
    output reg [7:0] data
);
    reg [7:0] mem [0:15];

    initial begin
        mem[0]  = 8'h5A;
        mem[1]  = 8'h48;
        mem[2]  = 8'h2E;
        mem[3]  = 8'h31;
        mem[4]  = 8'h30;
        mem[5]  = 8'h34;
        mem[6]  = 8'h35;
        mem[7]  = 8'h36;
        mem[8]  = 8'h38;
        mem[9]  = 8'h59;
        mem[10] = 8'h42;
        mem[11] = 8'h33;
        mem[12] = 8'h49;
        mem[13] = 8'h55;
        mem[14] = 8'h46;
        mem[15] = 8'h46;
    end

    always @(posedge clk)
        data <= mem[addr];
endmodule
