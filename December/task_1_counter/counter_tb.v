`timescale 1ns/1ps

module counter_tb;
    reg        clk;
    reg        rst;
    reg        en;
    reg        up_down;
    wire [3:0] count;

    counter dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .up_down(up_down),
        .count(count)
    );

    // 10 ns clock period (toggles every 5 ns)
    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, counter_tb);

        // Start in reset (matches your if (!rst) check)
        clk = 0;
        rst = 0;
        en = 0;
        up_down = 1;
        #12;

        // Release reset and count up past 15 -> 0
        rst = 1;
        en = 1;
        up_down = 1;
        #180;

        // Hold current count
        en = 0;
        #20;

        // Count down past 0 -> 15
        en = 1;
        up_down = 0;
        #180;

        // Reset again mid-run
        rst = 0;
        #10;
        rst = 1;
        #20;

        $finish;
    end
endmodule