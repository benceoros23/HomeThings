`timescale 1ns/1ps

module feladat1_t;
    reg clk;
    reg [3:0] addr;
    wire [7:0] data;
    integer i;

    feladat1 dut(
        .clk(clk),
        .addr(addr),
        .data(data)
    );

    initial begin
        clk = 1'b0;
        forever #5000 clk = ~clk;
    end

    initial begin
        addr = 4'd0;
        $display("ROM tartalom, 100 kHz-es orajel");
        for (i = 0; i < 16; i = i + 1) begin
            addr = i[3:0];
            @(posedge clk);
            #1;
            $display("Cim: %02h  Adat: %02h", addr, data);
        end
        $finish;
    end
endmodule
