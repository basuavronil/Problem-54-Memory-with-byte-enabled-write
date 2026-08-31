module ram_byte_enable_sync (
    input  wire        clk,
    input  wire        we,           // Master Write Enable
    input  wire [1:0]  addr,         // Memory Address
    input  wire [3:0]  byte_en,      // 1 bit per byte lane
    input  wire [31:0] w_data,       // 32-bit write data
    output reg  [31:0] r_data        // 32-bit synchronous read data
);

    // Memory array: 4 locations x 32 bits
    reg [31:0] mem [0:3];

    // Synchronous Write Logic
    always @(posedge clk) begin
        if (we) begin
            if (byte_en[0]) mem[addr][7:0]   <= w_data[7:0];
            if (byte_en[1]) mem[addr][15:8]  <= w_data[15:8];
            if (byte_en[2]) mem[addr][23:16] <= w_data[23:16];
            if (byte_en[3]) mem[addr][31:24] <= w_data[31:24];
        end
    end

    // Synchronous Read Logic (Latched on posedge clk)
    always @(posedge clk) begin
        r_data <= mem[addr];
    end

endmodule
