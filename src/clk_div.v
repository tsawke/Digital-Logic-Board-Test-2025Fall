//============================================================================
// 时钟分频模块
// 输入: 100MHz系统时钟
// 输出: 1Hz (用于计数), 1KHz (用于数码管扫描)
//============================================================================

module clk_div (
    input  wire clk,        // 100MHz 输入时钟
    input  wire rst_n,      // 复位信号
    output reg  clk_1hz,    // 1Hz 输出时钟
    output reg  clk_1khz    // 1KHz 输出时钟
);

    //========================================================================
    // 1Hz分频器 (100MHz / 100,000,000 = 1Hz)
    //========================================================================
    reg [26:0] cnt_1hz;
    localparam CNT_1HZ_MAX = 27'd50_000_000 - 1; // 半周期计数
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt_1hz <= 27'd0;
            clk_1hz <= 1'b0;
        end else if (cnt_1hz >= CNT_1HZ_MAX) begin
            cnt_1hz <= 27'd0;
            clk_1hz <= ~clk_1hz;
        end else begin
            cnt_1hz <= cnt_1hz + 1'b1;
        end
    end
    
    //========================================================================
    // 1KHz分频器 (100MHz / 100,000 = 1KHz)
    //========================================================================
    reg [16:0] cnt_1khz;
    localparam CNT_1KHZ_MAX = 17'd50_000 - 1; // 半周期计数
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt_1khz <= 17'd0;
            clk_1khz <= 1'b0;
        end else if (cnt_1khz >= CNT_1KHZ_MAX) begin
            cnt_1khz <= 17'd0;
            clk_1khz <= ~clk_1khz;
        end else begin
            cnt_1khz <= cnt_1khz + 1'b1;
        end
    end

endmodule
