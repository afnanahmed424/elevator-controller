module elevator(clk, rst, req, floor, up, down, door, seg);
    input clk, rst;
    input [7:0] req;
    output reg [2:0] floor;
    output reg up, down, door;
    output reg [6:0] seg;

    reg [7:0] pending;
    reg dir;
    reg [1:0] state;
    reg [2:0] timer;

    parameter IDLE = 0, MOVE = 1, DOOR = 2;

    integer i;
    reg above, below;

    always @(posedge clk) begin
        if (rst) begin
            floor <= 0;
            pending <= 0;
            dir <= 1;
            state <= IDLE;
            timer <= 0;
            up <= 0;
            down <= 0;
            door <= 0;
        end else begin
            pending <= pending | req;

            above = 0;
            below = 0;
            for (i = 0; i < 8; i = i + 1) begin
                if (pending[i] && i > floor) above = 1;
                if (pending[i] && i < floor) below = 1;
            end

            case (state)
                IDLE: begin
                    up <= 0;
                    down <= 0;
                    door <= 0;
                    if (pending[floor]) begin
                        pending[floor] <= 0;
                        state <= DOOR;
                        timer <= 0;
                    end else if (above || below) begin
                        if (dir && above) state <= MOVE;
                        else if (!dir && below) state <= MOVE;
                        else begin
                            dir <= ~dir;
                            state <= MOVE;
                        end
                    end
                end
                MOVE: begin
                    door <= 0;
                    if (dir) begin
                        up <= 1;
                        down <= 0;
                        if (floor < 7) floor <= floor + 1;
                    end else begin
                        up <= 0;
                        down <= 1;
                        if (floor > 0) floor <= floor - 1;
                    end
                    state <= IDLE;
                end
                DOOR: begin
                    up <= 0;
                    down <= 0;
                    door <= 1;
                    timer <= timer + 1;
                    if (timer == 3) begin
                        door <= 0;
                        state <= IDLE;
                    end
                end
            endcase
        end
    end

    always @(floor) begin
        case (floor)
            0: seg = 7'b1000000;
            1: seg = 7'b1111001;
            2: seg = 7'b0100100;
            3: seg = 7'b0110000;
            4: seg = 7'b0011001;
            5: seg = 7'b0010010;
            6: seg = 7'b0000010;
            7: seg = 7'b1111000;
            default: seg = 7'b1111111;
        endcase
    end
endmodule
