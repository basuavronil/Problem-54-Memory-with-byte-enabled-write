module ram_byte_enable_case_all (
    input  wire        clk,
    input  wire        we,           // Master Write Enable
    input  wire [1:0]  addr,         // Memory Address
    input  wire [3:0]  byte_en,      // 4-bit Byte Enable mask
    input  wire [31:0] w_data,       // Write Data
    output reg  [31:0] r_data        // Read Data
);

    reg [31:0] mem [0:3];

    always @(posedge clk) begin
        if (we) begin
            case (byte_en)
                // 0 Bytes Enabled (No-Operation)
                4'b0000: ; // Do nothing

                // Single Byte Enables
                4'b0001: mem[addr][7:0]   <= w_data[7:0];
                4'b0010: mem[addr][15:8]  <= w_data[15:8];
                4'b0100: mem[addr][23:16] <= w_data[23:16];
                4'b1000: mem[addr][31:24] <= w_data[31:24];

                // Two Byte Enables
                4'b0011: mem[addr][15:0]  <= w_data[15:0];   // Lower half-word
                4'b0101: begin
                             mem[addr][7:0]   <= w_data[7:0];
                             mem[addr][23:16] <= w_data[23:16];
                         end
                4'b0110: mem[addr][23:8]  <= w_data[23:8];   // Middle 16 bits
                4'b1001: begin
                             mem[addr][7:0]   <= w_data[7:0];
                             mem[addr][31:24] <= w_data[31:24];
                         end
                4'b1010: begin
                             mem[addr][15:8]  <= w_data[15:8];
                             mem[addr][31:24] <= w_data[31:24];
                         end
                4'b1100: mem[addr][31:16] <= w_data[31:16];  // Upper half-word

                // Three Byte Enables
                4'b0111: mem[addr][23:0]  <= w_data[23:0];   // Lower 24 bits
                4'b1011: begin
                             mem[addr][15:0]  <= w_data[15:0];
                             mem[addr][31:24] <= w_data[31:24];
                         end
                4'b1101: begin
                             mem[addr][7:0]   <= w_data[7:0];
                             mem[addr][31:16] <= w_data[31:16];
                         end
                4'b1110: mem[addr][31:8]  <= w_data[31:8];   // Upper 24 bits

                // All 4 Bytes Enabled
                4'b1111: mem[addr]        <= w_data;         // Full 32-bit word

                // Fallback (Safe synthesis guard)
                default: ; 
            endcase
        end else begin
            r_data <= mem[addr];
        end
    end

endmodule
