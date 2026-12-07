`timescale 1ns/1ps

module feladat4_t;
    reg clk;
    reg reset;
    reg START;
    reg [7:0] SW;
    wire [7:0] LED;

    feladat4 dut(
        .clk(clk),
        .reset(reset),
        .START(START),
        .SW(SW),
        .LED(LED)
    );

    initial begin
        clk = 1'b0;
        forever #5000 clk = ~clk;
    end

    initial begin
        reset = 1'b1;
        START = 1'b0;
        SW = 8'h00;
        repeat (2) @(posedge clk);
        reset = 1'b0;

        @(negedge clk);
        SW = 8'h49;
        START = 1'b1;
        @(negedge clk);
        START = 1'b0;

        wait (LED[7] == 1'b1);
        $display("Talalat: keresett=%02h LED=%02h cim=%0d", SW, LED, LED[3:0]);

        repeat (3) @(posedge clk);
        @(negedge clk);
        SW = 8'hAA;
        START = 1'b1;
        @(negedge clk);
        START = 1'b0;

        wait (LED[7] == 1'b1);
        $display("Nincs talalat: keresett=%02h LED=%02h cim=%0d", SW, LED, LED[3:0]);

        repeat (3) @(posedge clk);
        $finish;
    end

    initial begin
        $monitor("t=%0t state=%0d cim=%0h ROM=%02h LED=%02h",
                 $time, dut.state, dut.address, dut.rom_data, LED);
    end
endmodule
