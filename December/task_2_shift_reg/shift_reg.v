module shift_reg(
    input wire clk,
    input wire rst, //active low
    input wire [1:0]sel, // 00:hold, 01:left shift, 10:right shift, 11:load
    input wire sl, // lsb after left shift
    input wire sr, // msb after right shift
    input wire [3:0]data_in,
    output reg [3:0]q
);

always @(posedge clk)
begin
    if(!rst)
        q <= 4'd0;
    else
        begin
            case(sel)
                2'b00: q <= q;
                2'b01: q <= {q[2:0],sl}; 
                2'b10: q <= {sr, q[3:1]};
                2'b11: q <= data_in;
                default: q <= 4'd0;
            endcase
        end
end
endmodule

