# Windows 一代模式逐项索引

共 72 条挑战定义，另列冒险。各行按社区重建的内部标识定位，英文名是便于查找的标签。
适用条件和逐模式的机制说明见[论文附录](pvz-complexity.pdf)。标出的都是上界。

- **NP** 适用于多项式期限内、可以高效逐帧核验的可能通关。
- **PSPACE** 适用于状态位宽有界且能核验合法转移的无尽存在性。
- 需要对抗全部合法出怪、比较胜率或分析观测受限的策略时，先换成论文中对应的判定问题。
- 给定卡组、自由选卡、49 卡候选池、禁炮及限时是跨模式的约束。固定发行版内的有限个选择可用 P 的有限查表解释。

| 页面 | 模式 | 内部标识 | 基本分类 |
| --- | --- | --- | --- |
| 主线 | Adventure | `ADVENTURE` | 限期可赢 **NP** |
| 生存 | Survival Day Normal | `SURVIVAL_NORMAL_STAGE_1` | 限期可赢 **NP** |
| 生存 | Survival Night Normal | `SURVIVAL_NORMAL_STAGE_2` | 限期可赢 **NP** |
| 生存 | Survival Pool Normal | `SURVIVAL_NORMAL_STAGE_3` | 限期可赢 **NP** |
| 生存 | Survival Fog Normal | `SURVIVAL_NORMAL_STAGE_4` | 限期可赢 **NP** |
| 生存 | Survival Roof Normal | `SURVIVAL_NORMAL_STAGE_5` | 限期可赢 **NP** |
| 生存 | Survival Day Hard | `SURVIVAL_HARD_STAGE_1` | 限期可赢 **NP** |
| 生存 | Survival Night Hard | `SURVIVAL_HARD_STAGE_2` | 限期可赢 **NP** |
| 生存 | Survival Pool Hard | `SURVIVAL_HARD_STAGE_3` | 限期可赢 **NP** |
| 生存 | Survival Fog Hard | `SURVIVAL_HARD_STAGE_4` | 限期可赢 **NP** |
| 生存 | Survival Roof Hard | `SURVIVAL_HARD_STAGE_5` | 限期可赢 **NP** |
| 隐藏 | Survival Day Endless | `SURVIVAL_ENDLESS_STAGE_1` | 无尽存在 **PSPACE** |
| 隐藏 | Survival Night Endless | `SURVIVAL_ENDLESS_STAGE_2` | 无尽存在 **PSPACE** |
| 生存 | Survival Pool Endless | `SURVIVAL_ENDLESS_STAGE_3` | 无尽存在 **PSPACE** |
| 隐藏 | Survival Fog Endless | `SURVIVAL_ENDLESS_STAGE_4` | 无尽存在 **PSPACE** |
| 隐藏 | Survival Roof Endless | `SURVIVAL_ENDLESS_STAGE_5` | 无尽存在 **PSPACE** |
| 小游戏 | ZomBotany | `CHALLENGE_WAR_AND_PEAS` | 限期可赢 **NP** |
| 小游戏 | Wall-nut Bowling | `CHALLENGE_WALLNUT_BOWLING` | 限期可赢 **NP** |
| 小游戏 | Slot Machine | `CHALLENGE_SLOT_MACHINE` | 限期可赢 **NP** |
| 小游戏 | It's Raining Seeds | `CHALLENGE_RAINING_SEEDS` | 限期可赢 **NP** |
| 小游戏 | Beghouled | `CHALLENGE_BEGHOULED` | 限期可赢 **NP** |
| 小游戏 | Invisi-ghoul | `CHALLENGE_INVISIGHOUL` | 限期可赢 **NP** |
| 小游戏 | Seeing Stars | `CHALLENGE_SEEING_STARS` | 限期可赢 **NP** |
| 小游戏 | Zombiquarium | `CHALLENGE_ZOMBIQUARIUM` | 限期可赢 **NP** |
| 小游戏 | Beghouled Twist | `CHALLENGE_BEGHOULED_TWIST` | 限期可赢 **NP** |
| 小游戏 | Big Trouble Little Zombie | `CHALLENGE_LITTLE_TROUBLE` | 限期可赢 **NP** |
| 小游戏 | Portal Combat | `CHALLENGE_PORTAL_COMBAT` | 限期可赢 **NP** |
| 小游戏 | Column Like You See 'Em | `CHALLENGE_COLUMN` | 限期可赢 **NP** |
| 小游戏 | Bobsled Bonanza | `CHALLENGE_BOBSLED_BONANZA` | 限期可赢 **NP** |
| 小游戏 | Zombie Nimble Zombie Quick | `CHALLENGE_SPEED` | 限期可赢 **NP** |
| 小游戏 | Whack a Zombie | `CHALLENGE_WHACK_A_ZOMBIE` | 限期可赢 **NP** |
| 小游戏 | Last Stand | `CHALLENGE_LAST_STAND` | 限期可赢 **NP** |
| 小游戏 | ZomBotany 2 | `CHALLENGE_WAR_AND_PEAS_2` | 限期可赢 **NP** |
| 小游戏 | Wall-nut Bowling 2 | `CHALLENGE_WALLNUT_BOWLING_2` | 限期可赢 **NP** |
| 小游戏 | Pogo Party | `CHALLENGE_POGO_PARTY` | 限期可赢 **NP** |
| 小游戏 | Dr. Zomboss’s Revenge | `CHALLENGE_FINAL_BOSS` | 限期可赢 **NP** |
| 隐藏 | Art Challenge Wall-nut | `CHALLENGE_ART_CHALLENGE_WALLNUT` | 限期可赢 **NP** |
| 隐藏 | Sunny Day | `CHALLENGE_SUNNY_DAY` | 限期可赢 **NP** |
| 隐藏 | Unsodded | `CHALLENGE_RESODDED` | 限期可赢 **NP** |
| 隐藏 | Big Time | `CHALLENGE_BIG_TIME` | 限期可赢 **NP** |
| 隐藏 | Art Challenge Sunflower | `CHALLENGE_ART_CHALLENGE_SUNFLOWER` | 限期可赢 **NP** |
| 隐藏 | Air Raid | `CHALLENGE_AIR_RAID` | 限期可赢 **NP** |
| 隐藏 | Ice Level | `CHALLENGE_ICE` | 待核实或指定目标 |
| 隐藏 | Zen Garden | `CHALLENGE_ZEN_GARDEN` | 待核实或指定目标 |
| 隐藏 | High Gravity | `CHALLENGE_HIGH_GRAVITY` | 限期可赢 **NP** |
| 隐藏 | Grave Danger | `CHALLENGE_GRAVE_DANGER` | 限期可赢 **NP** |
| 隐藏 | Can You Dig It? | `CHALLENGE_SHOVEL` | 限期可赢 **NP** |
| 隐藏 | Dark Stormy Night | `CHALLENGE_STORMY_NIGHT` | 限期可赢 **NP** |
| 隐藏 | Bungee Blitz | `CHALLENGE_BUNGEE_BLITZ` | 限期可赢 **NP** |
| 隐藏 | Squirrel | `CHALLENGE_SQUIRREL` | 待核实或指定目标 |
| 隐藏 | Tree Of Wisdom | `TREE_OF_WISDOM` | 待核实或指定目标 |
| 解谜 | Vasebreaker 1 | `SCARY_POTTER_1` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 2 | `SCARY_POTTER_2` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 3 | `SCARY_POTTER_3` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 4 | `SCARY_POTTER_4` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 5 | `SCARY_POTTER_5` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 6 | `SCARY_POTTER_6` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 7 | `SCARY_POTTER_7` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 8 | `SCARY_POTTER_8` | 限期可赢 **NP** |
| 解谜 | Vasebreaker 9 | `SCARY_POTTER_9` | 限期可赢 **NP** |
| 解谜 | Vasebreaker Endless | `SCARY_POTTER_ENDLESS` | 无尽存在 **PSPACE** |
| 解谜 | I, Zombie 1 | `PUZZLE_I_ZOMBIE_1` | 限期可赢 **NP** |
| 解谜 | I, Zombie 2 | `PUZZLE_I_ZOMBIE_2` | 限期可赢 **NP** |
| 解谜 | I, Zombie 3 | `PUZZLE_I_ZOMBIE_3` | 限期可赢 **NP** |
| 解谜 | I, Zombie 4 | `PUZZLE_I_ZOMBIE_4` | 限期可赢 **NP** |
| 解谜 | I, Zombie 5 | `PUZZLE_I_ZOMBIE_5` | 限期可赢 **NP** |
| 解谜 | I, Zombie 6 | `PUZZLE_I_ZOMBIE_6` | 限期可赢 **NP** |
| 解谜 | I, Zombie 7 | `PUZZLE_I_ZOMBIE_7` | 限期可赢 **NP** |
| 解谜 | I, Zombie 8 | `PUZZLE_I_ZOMBIE_8` | 限期可赢 **NP** |
| 解谜 | I, Zombie 9 | `PUZZLE_I_ZOMBIE_9` | 限期可赢 **NP** |
| 解谜 | I, Zombie Endless | `PUZZLE_I_ZOMBIE_ENDLESS` | 无尽存在 **PSPACE** |
| 隐藏 | Upsell | `UPSELL` | 待核实或指定目标 |
| 隐藏 | Intro | `INTRO` | 待核实或指定目标 |

来源是社区重建提交 [c4692036 的挑战定义表](https://github.com/Patoke/re-plants-vs-zombies/blob/c4692036c5e11d227c8fb7c593b734dac96da028/Lawn/Widget/ChallengeScreen.cpp)和本地模式文本。隐藏条目能否正常进入可能随发行版改变。图鉴、商店、成就和移植版的目标见论文附录。
