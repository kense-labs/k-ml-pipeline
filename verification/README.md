# 有限域契约验证

- 实现提交 `057f9b40e5ef8c7739b21b363b7827c91c1a5548`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为确定性机器学习模型流水线持久化编码与校验和生成器，校验阶段顺序（预处理→估计器）并防止重复估计器。
- [独立判据及枚举](model.k) 生成 9 个观察值，期望为真的有 2 个，为假的有 7 个。
- 输入边界为流水线阶段序列、版本与特征维度组合共 24 组状态。
- 契约文件 SHA-256 为 `6a9c8cd49e23a03d6fd9679785d08b70334dad9e1b9eb41fc7205947dff1b0c0`。

## 结果

```text
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
states: 19 generated, 10 distinct, 0 left on queue, depth 2
actions (times enabled): Done=9 Evaluate=9
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if stages[n - 1] != 3 {` 改为 `    if stages[n - 1] == 3 {` 后，第 2 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
