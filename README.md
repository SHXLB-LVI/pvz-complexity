# 植物大战僵尸的通关判定

一篇中文版技术预印本和一个可以独立构建的 Lean 4 项目，区分有限通关、无尽生存、限时挑战、隐藏信息和胜率。

- [论文 PDF](paper/pvz-complexity.pdf)
- [LaTeX 源码](paper/main.tex)
- [模式与上界索引源码](paper/modes.tex)
- [Windows 一代逐项模式表](paper/mode-index.zh-CN.md)
- [Lean 4 项目](lean/)
- [机制依据与适用范围](paper/evidence.md)
- [第一次发到 GitHub](PUBLISH.zh-CN.md)

## 测试与复现

在 PowerShell 或终端进入本目录。安装 Elan 后，在 Lean 项目目录运行以下命令。项目不依赖 Mathlib。

```powershell
Set-Location lean
lake build
```

Lean 工具链固定在 `leanprover/lean4:v4.36.0`。构建检查语义引理、CNF 到电路判胜关卡的对应和双路战斗示例。构建会打印主要定理的公理依赖，正常不会出现 `sorryAx`。复杂度的机器成本分析与另外两个通用模型的归约在论文中给出。

从根目录重建 PDF。需要 XeLaTeX 和 ctex。本文使用 ctex 默认的中文字体设置，在 Windows 上使用系统字体，在常见 TeX Live 环境中可使用 Fandol。

```powershell
.\scripts\build-paper.ps1
```

## 结果如何解读

- 有明确多项式时域、可高效重放的广义关卡，其**可能通关**判定属于 NP。
- 有多项式位宽状态的无尽模型，其**存在安全且持续推进的路径**判定属于 PSPACE。
- 紧凑表示的完全观测对抗安全游戏有 EXPTIME 上界。隐藏罐子走部分观测模型，底层图的表示影响上界。
- NP 完全、PSPACE 完全和 EXPTIME 完全的下界针对通用电路模型。源码与论文均未给出仅使用原版单位和关卡规则的相应困难性归约。
- 项目未发布商业游戏程序、素材、种子存档或私人聊天记录。没有捆绑原版引擎，示例的数值是测试参数。

本文没有判定某个具体自制关卡是否有解。

