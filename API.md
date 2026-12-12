# 绘制指令录制接口草案

建议导入名为 `vector_paint`。以下为讨论用伪签名，未承诺 K ABI。

```text
record_draw(input, options) -> Result
paint_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 路径和绘制属性，首个夹具使用「为绘制指令录制构造最小有效路径和绘制属性，调用 record_draw。对照组覆盖闭合曲线、自交图形和空路径」 |
| 成功 | 返回图元或像素覆盖，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。退化几何不产生无穷坐标 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
