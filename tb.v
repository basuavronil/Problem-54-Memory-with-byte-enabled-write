`timescale 1ns / 1ps

module ram_byte_enable_sync_tb;

    reg        clk;
    reg        rst;
    reg        we;
    reg  [1:0] addr;
    reg  [3:0] byte_en;
    reg  [31:0] w_data;
    wire [31:0] r_data;

    // Instantiate Unit Under Test (UUT)
    ram_byte_enable_sync uut (
        .clk(clk),
        .we(we),
        .addr(addr),
        .byte_en(byte_en),
        .w_data(w_data),
        .r_data(r_data)
    );

    // Waveform dump configuration for GTKWave / EPWave
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, ram_byte_enable_sync_tb);
    end

    // Clock generation: 100MHz (Period = 10ns)
    always #5 clk = ~clk;

    initial begin
        clk = 0; we = 0; addr = 0; byte_en = 0; w_data = 0;

        // Step 1: Write initial full word
        @(posedge clk);
        we = 1; addr = 2'd0; byte_en = 4'b1111; w_data = 32'h11223344;
        
        // Step 2: Disable write and present address
        @(posedge clk);
        we = 0; addr = 2'd0;
        
        // Output is not ready immediately here! Must wait for next clock edge
        @(posedge clk);
        #1; $display("Sync Read Result -> Addr 0: 0x%h (Expected: 11223344)", r_data);

        // Step 3: Write to Byte 1 only
        we = 1; addr = 2'd0; byte_en = 4'b0010; w_data = 32'hFFFF99FF;

        // Step 4: Read updated location synchronously
        @(posedge clk);
        we = 0; addr = 2'd0;

        @(posedge clk);
        #1; $display("Sync Read Result -> Addr 0: 0x%h (Expected: 11229944)", r_data);

        // Hold simulation open for final waveform sampling
        #10;
        $finish;
    end

endmodule
