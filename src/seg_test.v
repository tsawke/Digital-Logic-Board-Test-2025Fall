//============================================================================
// 数码管测试模块
// 功能: 8位数码管动态扫描，显示0-99999999循环计数
//============================================================================

module seg_test (
    input  wire       clk,         // 系统时钟
    input  wire       rst_n,       // 复位信号
    input  wire       clk_1hz,     // 1Hz时钟
    input  wire       clk_1khz,    // 1KHz时钟 (扫描用)
    output reg  [7:0] seg,         // 段选信号 (低电平有效)
    output reg  [7:0] an           // 位选信号 (低电平有效)
);

    //========================================================================
    // 计数器 (0 ~ 99999999)
    //========================================================================
    reg [26:0] count;
    reg clk_1hz_d;
    wire clk_1hz_posedge = clk_1hz & ~clk_1hz_d;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            clk_1hz_d <= 1'b0;
        else
            clk_1hz_d <= clk_1hz;
    end
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            count <= 27'd0;
        end else if (clk_1hz_posedge) begin
            if (count >= 27'd99_999_999)
                count <= 27'd0;
            else
                count <= count + 1'b1;
        end
    end
    
    //========================================================================
    // BCD转换 - 提取每一位数字
    //========================================================================
    wire [3:0] digit0 = count % 10;
    wire [3:0] digit1 = (count / 10) % 10;
    wire [3:0] digit2 = (count / 100) % 10;
    wire [3:0] digit3 = (count / 1000) % 10;
    wire [3:0] digit4 = (count / 10000) % 10;
    wire [3:0] digit5 = (count / 100000) % 10;
    wire [3:0] digit6 = (count / 1000000) % 10;
    wire [3:0] digit7 = (count / 10000000) % 10;
    
    //========================================================================
    // 数码管扫描控制
    //========================================================================
    reg [2:0] scan_cnt;
    reg clk_1khz_d;
    wire clk_1khz_posedge = clk_1khz & ~clk_1khz_d;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            clk_1khz_d <= 1'b0;
        else
            clk_1khz_d <= clk_1khz;
    end
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            scan_cnt <= 3'd0;
        else if (clk_1khz_posedge)
            scan_cnt <= scan_cnt + 1'b1;
    end
    
    //========================================================================
    // 位选信号生成
    //========================================================================
    always @(*) begin
        case (scan_cnt)
            3'd0: an = 8'b11111110;
            3'd1: an = 8'b11111101;
            3'd2: an = 8'b11111011;
            3'd3: an = 8'b11110111;
            3'd4: an = 8'b11101111;
            3'd5: an = 8'b11011111;
            3'd6: an = 8'b10111111;
            3'd7: an = 8'b01111111;
            default: an = 8'b11111111;
        endcase
    end
    
    //========================================================================
    // 当前显示的数字
    //========================================================================
    reg [3:0] current_digit;
    always @(*) begin
        case (scan_cnt)
            3'd0: current_digit = digit0;
            3'd1: current_digit = digit1;
            3'd2: current_digit = digit2;
            3'd3: current_digit = digit3;
            3'd4: current_digit = digit4;
            3'd5: current_digit = digit5;
            3'd6: current_digit = digit6;
            3'd7: current_digit = digit7;
            default: current_digit = 4'd0;
        endcase
    end
    
    //========================================================================
    // 七段数码管译码 (共阴极，低电平有效)
    // seg[7:0] = {dp, g, f, e, d, c, b, a}
    //========================================================================
    always @(*) begin
        case (current_digit)
            4'd0: seg = 8'b11000000; // 0
            4'd1: seg = 8'b11111001; // 1
            4'd2: seg = 8'b10100100; // 2
            4'd3: seg = 8'b10110000; // 3
            4'd4: seg = 8'b10011001; // 4
            4'd5: seg = 8'b10010010; // 5
            4'd6: seg = 8'b10000010; // 6
            4'd7: seg = 8'b11111000; // 7
            4'd8: seg = 8'b10000000; // 8
            4'd9: seg = 8'b10010000; // 9
            default: seg = 8'b11111111; // 全灭
        endcase
    end

endmodule
