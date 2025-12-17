# EGO1 开发板功能测试 - 操作指南

## 📋 项目简介

本项目用于验证 **Xilinx Artix-7 EGO1** 开发板的核心硬件功能是否正常工作。

### 测试模块

| 模块 | 数量 | 测试内容 |
|------|------|----------|
| LED | 16个 | 流水灯效果 |
| 按键 | 5个 | 按键响应 → LED |
| 拨码开关 | 8个 | 开关状态 → LED |
| 数码管 | 8位 | 0-99999999 计数显示 |

---

## 🚀 快速开始

### 第一步：启动Vivado

1. **双击** `start_vivado.bat`
2. 等待Vivado自动创建并打开项目
3. 首次运行约需1-2分钟

### 第二步：综合与实现

在Vivado中依次执行：

```
Flow Navigator (左侧面板)
    ↓
1. Run Synthesis    → 等待完成（约2-3分钟）
    ↓
2. Run Implementation → 等待完成（约3-5分钟）
    ↓
3. Generate Bitstream → 等待完成（约1-2分钟）
```

### 第三步：下载到开发板

1. 用USB线连接EGO1开发板到电脑
2. 打开板子电源开关
3. 在Vivado中：
   - 点击 `Open Hardware Manager`
   - 点击 `Open Target` → `Auto Connect`
   - 点击 `Program Device`
   - 选择生成的 `.bit` 文件
   - 点击 `Program`

---

## 🎮 测试操作说明

### 测试模式选择

使用 **SW7 和 SW6**（最右边两个拨码开关）选择测试模式：

| SW7 | SW6 | 模式 | 说明 |
|:---:|:---:|------|------|
| OFF | OFF | 流水灯模式 | 16个LED依次点亮 |
| OFF | ON | 拨码开关模式 | SW0-SW5控制LED0-LED5 |
| ON | OFF | 按键模式 | 按键控制LED11-LED15 |
| ON | ON | 混合模式 | 流水灯 + 按键同时工作 |

### 各模块测试方法

#### 🔴 LED测试
1. 将SW7、SW6都拨到OFF（流水灯模式）
2. 观察16个LED是否依次点亮
3. 每个LED应该亮约1秒

#### 🔘 按键测试
1. 将SW7拨到ON，SW6拨到OFF（按键模式）
2. 依次按下5个按键
3. 对应的LED11-LED15应该亮起

#### ⚙️ 拨码开关测试
1. 将SW7拨到OFF，SW6拨到ON（拨码开关模式）
2. 拨动SW0-SW5
3. 对应的LED0-LED5应该跟随开关状态

#### 📟 数码管测试
- 无需特殊操作
- 8位数码管会自动从0开始计数
- 每秒加1

---

## ❓ 常见问题

### Q: Vivado启动失败？
检查Vivado安装路径是否正确：
```
E:\Xilinx\2025.1\Vivado\bin\vivado.bat
```

### Q: 综合时报错？
确保所有源文件都已正确添加。在Vivado中检查：
- Sources窗口是否包含所有.v文件
- Constraints窗口是否包含ego1.xdc

### Q: 下载失败？
1. 检查USB连接是否正常
2. 确认开发板电源已打开
3. 尝试重新连接：`Open Target` → `Auto Connect`

### Q: LED/数码管不亮？
1. 确认比特流已正确下载
2. 检查对应的测试模式是否正确设置

---

## 📁 项目文件结构

```
DL-BoardTest/
├── start_vivado.bat          ← 双击启动
├── README_操作指南.md         ← 本文档
├── src/
│   ├── top.v                 ← 顶层模块
│   ├── clk_div.v             ← 时钟分频
│   ├── led_test.v            ← LED测试
│   ├── btn_test.v            ← 按键测试
│   ├── sw_test.v             ← 拨码开关测试
│   └── seg_test.v            ← 数码管测试
├── constraints/
│   └── ego1.xdc              ← 引脚约束
└── project/                   ← Vivado项目文件
```

---

## ✅ 测试检查清单

下载成功后，请逐项确认：

- [ ] 流水灯模式：16个LED依次点亮
- [ ] 拨码开关模式：SW0-SW5控制LED0-LED5
- [ ] 按键模式：5个按键分别控制LED11-LED15
- [ ] 数码管：8位显示0-99999999计数

**全部通过 = 开发板功能完好！** 🎉
