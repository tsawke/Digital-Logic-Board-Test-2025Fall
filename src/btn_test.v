//============================================================================
// 按键测试模块
// 功能: 按键消抖，按下时对应LED亮起
//============================================================================

module btn_test (
    input  wire        clk,        // 系统时钟
    input  wire        rst_n,      // 复位信号
    input  wire [4:0]  btn,        // 5个按键输入
    output wire [15:0] led         // LED输出
);

    //========================================================================
    // 按键消抖 (约20ms消抖时间)
    //========================================================================
    reg [4:0] btn_sync1, btn_sync2;  // 同步器
    reg [4:0] btn_debounced;          // 消抖后的按键状态
    reg [19:0] debounce_cnt [4:0];    // 消抖计数器
    
    // 两级同步
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            btn_sync1 <= 5'b0;
            btn_sync2 <= 5'b0;
        end else begin
            btn_sync1 <= btn;
            btn_sync2 <= btn_sync1;
        end
    end
    
    // 消抖逻辑
    genvar i;
    generate
        for (i = 0; i < 5; i = i + 1) begin : debounce_gen
            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    debounce_cnt[i] <= 20'd0;
                    btn_debounced[i] <= 1'b0;
                end else begin
                    if (btn_sync2[i] != btn_debounced[i]) begin
                        if (debounce_cnt[i] >= 20'd2_000_000) begin // 20ms @ 100MHz
                            btn_debounced[i] <= btn_sync2[i];
                            debounce_cnt[i] <= 20'd0;
                        end else begin
                            debounce_cnt[i] <= debounce_cnt[i] + 1'b1;
                        end
                    end else begin
                        debounce_cnt[i] <= 20'd0;
                    end
                end
            end
        end
    endgenerate
    
    //========================================================================
    // 按键映射到LED
    // BTN[4:0] -> LED[15:11]
    //========================================================================
    assign led = {btn_debounced, 11'b0};

endmodule
