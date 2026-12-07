module feladat4(
    input wire clk,
    input wire reset,
    input wire START,
    input wire [7:0] SW,
    output reg [7:0] LED
);
    localparam IDLE = 3'd0;
    localparam READ = 3'd1;
    localparam CHECK = 3'd2;
    localparam DONE = 3'd3;

    reg [2:0] state;
    reg [7:0] search_value;
    reg [3:0] address;
    wire [7:0] rom_data;

    feladat1 rom(
        .clk(clk),
        .addr(address),
        .data(rom_data)
    );

    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
            search_value <= 8'h00;
            address <= 4'd0;
            LED <= 8'h00;
        end else begin
            case (state)
                IDLE: begin
                    if (START) begin
                        search_value <= SW;
                        address <= 4'd0;
                        LED <= 8'h00;
                        state <= READ;
                    end
                end
                READ: begin
                    state <= CHECK;
                end
                CHECK: begin
                    if (rom_data == search_value) begin
                        LED[7] <= 1'b1;
                        LED[6] <= 1'b1;
                        LED[3:0] <= address;
                        state <= DONE;
                    end else if (address == 4'd15) begin
                        LED[7] <= 1'b1;
                        LED[6] <= 1'b0;
                        LED[3:0] <= 4'd0;
                        state <= DONE;
                    end else begin
                        address <= address + 1'b1;
                        state <= READ;
                    end
                end
                DONE: begin
                    if (START) begin
                        search_value <= SW;
                        address <= 4'd0;
                        LED <= 8'h00;
                        state <= READ;
                    end
                end
                default: begin
                    state <= IDLE;
                    LED <= 8'h00;
                end
            endcase
        end
    end
endmodule
