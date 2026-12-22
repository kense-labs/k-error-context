# 有限域契约验证

- 实现提交 `5dcbfc8ba2cc6d53a5d6e51f0f332e4ec33dc2db`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为拥有上下文文本的错误链，最多 16 层，从外向内查询。
- [独立判据及枚举](model.k) 生成 22 个观察值，期望为真的有 18 个，为假的有 4 个。
- 输入边界为包装深度 0..19，检查新增结果及根因不变。
- 契约文件 SHA-256 为 `e7164c38ea641c9ade38dbe91cf8245b9e2b4e87d42210b68350f21282ad960c`。

## 结果

```text
states: 43 generated, 22 distinct, 0 left on queue, depth 2
actions (times enabled): Done=21 Evaluate=21
VERDICT: PASS
states: 45 generated, 23 distinct, 0 left on queue, depth 2
actions (times enabled): Done=22 Evaluate=22
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if e.depth < 0 || e.depth >= 16 || op.len == 0 || op.len > 127 { return false; }` 改为 `if e.depth < 0 || e.depth >= 15 || op.len == 0 || op.len > 127 { return false; }` 后，第 15 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
