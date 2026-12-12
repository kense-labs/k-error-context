# k-error-context

K 语言的错误上下文链库。**实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

拥有上下文文本的错误链，最多 16 层，从外向内查询。

## 使用

```k
import error_context from "kense-labs/k-error-context@main";
```

[实际接口](error_context.k) · [端到端调用示例](tests/e2e.k) · [有限域验证与反例](verification/README.md)

```sh
k run tests/e2e.k
k run verification/model.k
```

验证域为包装深度 0..19，检查新增结果及根因不变。 [原始设计](DESIGN.md)、[接口提案](API.md)与[验收规划](ACCEPTANCE.md)用于追踪后续工作，未覆盖的能力不计为已实现。
