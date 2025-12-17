//============================================================================
// LED流水灯测试模块
// 功能: 16个LED依次点亮，形成流水效果
//============================================================================

module led_test (
    input  wire        clk,        // 系统时钟
    input  wire        rst_n,      // 复位信号
    input  wire        clk_1hz,    // 1Hz时钟
    output reg  [15:0] led         // LED输出
);

    //========================================================================
    // 检测1Hz时钟上升沿
    //========================================================================
    reg clk_1hz_d;
    wire clk_1hz_posedge = clk_1hz & ~clk_1hz_d;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            clk_1hz_d <= 1'b0;
        else
            clk_1hz_d <= clk_1hz;
    end
    
    //========================================================================
    // 流水灯移位逻辑
    //========================================================================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            led <= 16'h0001; // 初始状态：LED0亮
        end else if (clk_1hz_posedge) begin
            // 循环左移
            led <= {led[14:0], led[15]};
        end
    end

endmodule
