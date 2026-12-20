# 有限域契约验证

- 实现提交 `119552c60d00bbe72b6a8a52c3041cc3cfbcbc37`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为不等距工业测点时序线性插值重建，严格校验时间单调递增、目标时刻不外推且相邻采样均无缺测。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 5 个，为假的有 11 个。
- 输入边界为插值时刻、单调性破坏与端点数共 16 组不等距采样重建验证。
- 契约文件 SHA-256 为 `83691e0b69fa77db6620eaceaede531abd53e74ec84c081098abb2d323ee75ec`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `            let v = vals[i] + ((target_t - ts[i]) * (vals[i + 1] - vals[i])) / dt;` 改为 `            let v = vals[i];` 后，第 10 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
