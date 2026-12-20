# 有限域契约验证

- 实现提交 `517f63400e95d0d21e807353b065a9bfaecf611d`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为系统运行时长计算器，基于启动单调读数与当前单调读数计算运行秒数并分解为天/时/分/秒，拒绝时钟倒退。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 6 个，为假的有 18 个。
- 输入边界为时钟源可用性、启动读数与当前读数组合共 40 组运行时长计算与分解校验。
- 契约文件 SHA-256 为 `16ddd03b7963411fd73fe2f545ad0d11ad8386537e1c67d0dbfc64b81c6afc4a`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if now_sec < boot_sec || boot_sec < 0 {` 改为 `    if now_sec <= boot_sec || boot_sec < 0 {` 后，第 16 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
