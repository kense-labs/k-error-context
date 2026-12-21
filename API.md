# 错误上下文链接口草案

建议导入名为 `error_context`。以下为讨论用伪签名，未承诺 K ABI。

```text
new_error(code, cause)
wrap(e, operation)
pop(e)
clear_context(e)
depth(e)
has_context(e)
operation(e, index)
root_operation(e)
cause(e)
code(e)
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 结构化错误，首个夹具使用「为文件不存在的错误先附加 read 再附加 load」 |
| 成功 | 返回可追溯诊断，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。缺少位置时仍能读取原始原因 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
