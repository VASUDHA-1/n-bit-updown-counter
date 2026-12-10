module tb_updown_counter;

reg clk;
reg reset;
reg up_down;
wire [3:0] count;

updown_counter #(4) uut (
    .clk(clk),
    .reset(reset),
    .up_down(up_down),
    .count(count)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    up_down = 1;

    #10 reset = 0;

    #50 up_down = 0;

    #50 $finish;
end

endmodule
