module shift_reg_tb();
reg clk;
reg rst;
reg [1:0]sel;
reg sl;
reg sr;
reg [3:0]data_in;
wire [3:0]q;

shift_reg dut (
    .clk(clk),
    .rst(rst),
    .sel(sel),
    .sl(sl),
    .sr(sr),
    .data_in(data_in),
    .q(q)
);

always #5 clk = ~clk;

initial 
begin
    $dumpfile("dump.vcd");
    $dumpvars(0,shift_reg_tb);

    // 1. Startup active-low reset (2 rising edges)
        clk = 0;
        rst = 0;
        sel = 2'b00;
        sl = 0;
        sr = 0;
        data_in = 4'b0000;
        #16;

        // 2. Parallel load 4'b1010 (A)
        rst = 1;
        sel = 2'b11;
        data_in = 4'b1010;
        #10;

        // 3. Hold for 2 clock cycles
        sel = 2'b00;
        #20;

        // 4. Shift left 4 cycles (feeding sl into LSB)
        sel = 2'b01;
        sl = 1; #10;
        sl = 0; #10;
        sl = 1; #10;
        sl = 1; #10;

        // 5. Shift right 4 cycles (feeding sr into MSB)
        sel = 2'b10;
        sr = 0; #10;
        sr = 1; #10;
        sr = 0; #10;
        sr = 0; #10;

        // 6. Mid-run reset & resume counting/loading
        rst = 0;
        #12;
        rst = 1;
        sel = 2'b11;
        data_in = 4'b0111;
        #10;
        sel = 2'b00;
        #20;

        $finish;
    end
endmodule
    
