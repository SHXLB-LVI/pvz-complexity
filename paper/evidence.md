# 机制核对与论证边界

## 本地版本

- 英文 Windows 原版的目录标识为 `Plants_Vs_Zombies_V1.0.0.1051_EN`。其中 `README.txt` 指定 `PlantsVsZombies.exe` 为英文原版，与同目录另存的版本区分。
- 本地 `PlantsVsZombies.exe` 的 SHA-256 为 `9397ca2dc3a4560eba5f87aef40fd800786ba0312716729ccbdbda185abee27d`。该值只标识本地文件。
- 已有解包资源 `properties/LawnStrings.txt` 中可查 `SURVIVAL_*_NORMAL`、`SURVIVAL_*_HARD`、`SURVIVAL_*_ENDLESS`、`I_ZOMBIE_ENDLESS`、`SCARY_POTTER_ENDLESS` 及小游戏标签。菜单文本可核对名称，不能给出帧级机制。
- DLC v2.5.1 本地压缩包包含 `Help.txt` 和补丁。没有通过这份说明确认具体限时关的名字、规则及秒数。论文将 DLC 用作可以加设计时规则的改版语境。

## 公开机制索引

社区逆向重建 [re-plants-vs-zombies](https://github.com/Patoke/re-plants-vs-zombies/tree/c4692036c5e11d227c8fb7c593b734dac96da028)，固定提交 `c4692036c5e11d227c8fb7c593b734dac96da028`。

| 参考位置 | 可核对内容 |
|---|---|
| `Lawn/Widget/ChallengeScreen.cpp` 的挑战定义表 | 多个生存场景、隐藏菜单、有限谜题、小游戏 |
| `Lawn/Board.cpp` 的 `PickZombieWaves`、`UpdateGameObjects` | 波预算、旗波和各对象更新顺序 |
| `Lawn/Challenge.cpp` 的 `IZombieUpdate`、`ScaryPotterPopulate` | 吃脑谜题的进度、罐子轮的填充 |
| `Lawn/Plant.cpp` 的 `UpdateCobCannon` 和 `CobCannonFire` | 炮的独立阶段、目标和发射 |
| `Lawn/Projectile.cpp` 的 `FindCollisionTarget`、`IsSplashDamage` | 目标检查、碰撞和溅射 |
| `Lawn/Zombie.cpp` 的僵尸更新与伤害处理 | 行为状态、血量及护具、速度和攻击相位 |

社区重建与本地资源没有逐帧校准。本项目既不复刻引擎，也不发布游戏文件或逆向重建的源文件。论文给出一般机制的状态清单和适用条件。若要为某个原版或改版关卡发布可核验胜局，需另提供关卡实例、规则版本及真实回放。

## 模式与文献核对

- [Windows 一代逐项模式表](mode-index.zh-CN.md)包含重建挑战定义表的全部 72 项和冒险主线。官方 Readme 列正常入口，也用来交叉核对人类可读的名字。未完工条目与菜单辅助入口单独标注。
- 论文附录另列有发行资料支持的主机、掌机、移动、重植及区域玩法。每项按明确的判定目标和输入假设选上界。版本相关的触屏输入、时钟、赛事规则或隐藏终局需要按具体版本检查。
- Reddy P. 等论文的出版记录和正文可核对。设计部分只对一个白天关的流程建模。Suttichaya 的塔防下界针对另一款游戏的放塔与最短路目标。相关工作节保留这些区别。
