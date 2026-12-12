# 有限域契约验证

- 实现提交 `76cf52800d9b462c94afdfa9d7ca3fc165f577e3`，工具 `k v0.2.2-1-gad64ed9-dirty (runtime 2f7840622c2e)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为拥有上下文文本的错误链，最多 16 层，从外向内查询。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 16 个，为假的有 4 个。
- 输入边界为包装深度 0..19，检查新增结果及根因不变。
- 契约文件 SHA-256 为 `394329cc8ccacccfac4f3bd70c839f2c3f7552067565687832e36979cf7f4a18`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if e.depth == 16 || op.len == 0 || op.len > 127 { return false; }` 改为 `    if e.depth >= 15 || op.len == 0 || op.len > 127 { return false; }` 后，第 15 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
