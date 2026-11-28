module tb_elevator;
    reg clk, rst;
    reg [7:0] req;
    wire [2:0] floor;
    wire up, down, door;
    wire [6:0] seg;

    elevator uut(clk, rst, req, floor, up, down, door, seg);

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        req = 0;
        #20 rst = 0;

        req = 8'b00001000;
        #10 req = 0;
        #200;

        req = 8'b10000001;
        #10 req = 0;
        #400;

        $display("final floor = %0d, seg = %b", floor, seg);
        $finish;
    end

    always @(posedge clk)
        $display("t=%0t floor=%0d up=%b down=%b door=%b", $time, floor, up, down, door);
endmodule
