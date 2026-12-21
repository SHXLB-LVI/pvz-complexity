# Lean 4 项目

在此目录运行 `lake build`。使用 Elan 安装 Lean 后，工具链版本由 `lean-toolchain` 选择。无需 Mathlib。

| 文件 | 内容 |
|---|---|
| `PvZComplexity.lean` | 有界回放证书、随机支持、周期及不变性、分半可达性和交替判定 |
| `PvZComplexity/Circuit.lean` | CNF 可满足性与有界电路关卡通关等价 |
| `PvZComplexity/Examples.lean` | 双路战斗与隐藏行示例，测试落点、延时、冷却、截止时刻及随机支持 |

`lake build` 会检查全部模块和示例。代码证明模型语义。时间与空间成本、其他困难性归约以及对真实游戏规则的适用条件由论文给出。

