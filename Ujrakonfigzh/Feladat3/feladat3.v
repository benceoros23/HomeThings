module feladat3(
    input wire clk,
    input wire [3:0] SW,
    output reg [7:0] AN,
    output reg [6:0] SEG,
    output wire DP
);
    reg [19:0] scan_count;
    reg [7:0] rom_data [0:3];
    reg [3:0] digit_value;
    reg [2:0] digit_index;
    reg [1:0] fetch_index;
    reg [1:0] delayed_index;
    wire [7:0] rom_q;
    wire [3:0] rom_addr;

    assign DP = 1'b1;
    assign rom_addr = SW + fetch_index;

    feladat1 rom(
        .clk(clk),
        .addr(rom_addr),
        .data(rom_q)
    );

    always @(posedge clk) begin
        scan_count <= scan_count + 1'b1;
        delayed_index <= fetch_index;
        rom_data[delayed_index] <= rom_q;
        fetch_index <= fetch_index + 1'b1;
    end

    always @* begin
        digit_index = scan_count[19:17];
        case (digit_index)
            3'd0: digit_value = rom_data[0][7:4];
            3'd1: digit_value = rom_data[0][3:0];
            3'd2: digit_value = rom_data[1][7:4];
            3'd3: digit_value = rom_data[1][3:0];
            3'd4: digit_value = rom_data[2][7:4];
            3'd5: digit_value = rom_data[2][3:0];
            3'd6: digit_value = rom_data[3][7:4];
            default: digit_value = rom_data[3][3:0];
        endcase

        AN = 8'b11111111;
        AN[digit_index] = 1'b0;

        case (digit_value)
            4'h0: SEG = 7'b1000000;
            4'h1: SEG = 7'b1111001;
            4'h2: SEG = 7'b0100100;
            4'h3: SEG = 7'b0110000;
            4'h4: SEG = 7'b0011001;
            4'h5: SEG = 7'b0010010;
            4'h6: SEG = 7'b0000010;
            4'h7: SEG = 7'b1111000;
            4'h8: SEG = 7'b0000000;
            4'h9: SEG = 7'b0010000;
            4'hA: SEG = 7'b0001000;
            4'hB: SEG = 7'b0000011;
            4'hC: SEG = 7'b1000110;
            4'hD: SEG = 7'b0100001;
            4'hE: SEG = 7'b0000110;
            default: SEG = 7'b0001110;
        endcase
    end
endmodule
