# 新游戏开发快速上手（Onboarding）

> 目标：读完本文即可直接动手做一个新的小游戏，不必先翻遍全仓库。
> 所有路径相对仓库根目录（`MiniGames/`）。

## 1. 先读这 4 样东西

1. **`rules.md`** —— 硬规则。最常见的踩坑：
   - MC 版本以 `mcversion.txt` 为准（当前 `26.4.1`）。
   - 玩家数据不能用 `/data` 读 NBT 存储，长期数据放计分板；临时数据可用 `temp` 计分板 + 函数 + 公共名字（如 `execute store result score temp.x temp run data get entity @s Pos[0]`）。
   - 公共计分板：`state` 存长期状态（加游戏前缀如 `sculk.state`）；`board` 存临时状态；`temp` 存临时数据（父调用结束即失效，无需手动清理）。
   - **少用/不用 Macros**（`$` 行），优先枚举展开；仅当枚举项 >20 或无法实现时才用。
   - **不得执行 `team add` / `team remove`**；需要队伍时在 `datapacks/develop/data/minecraft/function/dev/temp/` 新建本游戏自己的创建函数（如 `platform_drop_team.mcfunction`）（用户手动执行）。
   - `scoreboard players operation` 的另一个操作数必须给 objective 名，不能用纯数字。
   - 文件编码：UTF-8 无 BOM，Windows 下 CRLF；MC 命令文本里换行写 `\n`。
   - 不自动下载客户端/服务端测试；改完自己跑静态检查，游戏内验收交给用户。
   - 少增加/不增加新的计分板。尽量使用已有的公共计分板/API。
2. **`note.md`** —— 常用代码片段与公共 API 速查（通用启动检测、设置检测、分队 API、抗性 25 与 `force_damage` 等）。
3. **`GLOSSARY.md`** —— 项目术语表，命名时优先复用。
4. **`docs/agents/`** —— 本地 issue tracker（`.scratch/<feature>/spec.md`、`issues/NN-*.md`）与 triage 标签约定。

## 2. 仓库地图（你只需要知道这些）

```
MiniGames/
├─ rules.md / note.md / QUICKPLAY.md / mcversion.txt
├─ .scratch/<feature>/spec.md          # 新游戏规格书（本地 issue tracker）
├─ docs/games/<gameid>.md              # 玩法/流程/坐标/告示牌/调试入口
├─ docs/data/<gameid>.md               # 数值与数据结构
├─ docs/adr/000N-*.md                  # 架构决策（先看 0003）
├─ debug/sample/a_demo_game_sample/    # 【新游戏起点】流程骨架模板，直接 cp -r 复制后再改玩法
├─ debug/scripts/                      # 静态自检脚本（改完必跑）
└─ datapacks/
   ├─ map_main/                        # 大厅/主循环/公共接入（setup/main/seconds）
   ├─ map_all/                         # 组队 API（team/api/*）
   ├─ map_game_3rd/                    # 新游戏放这里（旧游戏在 map_game_2nd 等）
   ├─ utils/                           # 公共：区域重置、分队、玩家工具
   ├─ small_games/                     # 小游戏派对随机池
   └─ item_gun/                        # 枪械引擎（可选）
```

**新游戏的代码位置**：`datapacks/map_game_3rd/data/minecraft/function/<gameid>/`（命名空间统一 `minecraft`，函数调用写 `minecraft:<gameid>/...` 或省略命名空间）。

## 3. 从游戏模板开始：**直接复制 `debug/sample`，不要手搓轮子**

**先复制模板，再改玩法**——不要从零手写一套 join/trystart/start/reset/over/tick/second。仓库已提供现成骨架 **`debug/sample/a_demo_game_sample/`**，这是新游戏的起点，也是全仓库统一的入口/等待区/重置/结算/派对给分写法。

### 模板怎么用（3 步）

1. 复制整目录到你的游戏目录：
   ```bash
   cp -r debug/sample/a_demo_game_sample datapacks/map_game_3rd/data/minecraft/function/<gameid>
   ```
2. 把模板里的占位符替换成你的游戏（可参考文件内注释或现有游戏同名文件）：
   `$(gameid)` 游戏 id（如 `platform_drop`）、`$(team)` 游戏 MC 队伍名（通常同 `<gameid>`）、`$(NAME)` 显示名、`$(NAME_COLOR)` 颜色代码、`$(DES)` 副标题、`$(DES2)` 一句话玩法、`$(tp_dim)` 维度（`minecraft:overworld` 等）、`$(tp_pos)` 等候区坐标、`$(min_player)` 最少人数，以及 `reset.mcfunction` / `tick.mcfunction` / `resetover.mcfunction` / `second.mcfunction` 里的中文占位（重置逻辑、重置区块、中心区域、范围、重生坐标、旁观坐标、游戏坐标、死亡检测）。
3. 在模板给的骨架上填玩法：`tick.mcfunction` 写每 tick 判定、`second.mcfunction` 写每秒计时/HUD、`died.mcfunction` 写淘汰/扣分、`over/` 写结算与给分。再把第 4 节的全局接线补齐。

> **不一定要自建排名规则**：排名是可选复杂度，**只有用户明确要求“显示所有/完整排名”时才需要完整排名系统**；否则**直接用 sample 里的结算给分写法**（`died.mcfunction` 数剩余冒险玩家人数 → 0/1/2/3/4 对应 `win_score` 5/4/3/2/1；`over.mcfunction` 给每个剩余冒险玩家 `win_score {score:3}`），一行 `rank/` 目录都不用建，先把游戏跑通。需要“按分数取前几名”时，可以照 `fishing`/`mining` 的 `calc/highest.mcfunction` 只找前几名（前 5），不用把每个人的名次都算出来；需要“先到先得”时再参考 `blockrace`（都见第 5 节「派对给分」）。

### 模板已帮你写好的东西（含内带占位符）

- `join.mcfunction`：组队 `can_join` 两行、`team join`、进等候区、清物品/效果、回满血、`state 1..` 自动 `spec`、全局旁观提示。
- `spec.mcfunction`：对局中加入者转旁观。
- `trystart.mcfunction`：点击音、人数计数、`state 1..` 拒绝、管理员 `admin/play/canplay` 校验、人数不足提示与 `start` 调用。
- `start.mcfunction`：`state=1`、把参与者关起来旁观、清包清效果、准备标题、调 `try_reset`。
- `try_reset.mcfunction` + `reset.mcfunction`：`forceload add` → 等 `loaded` → 清掉落物 → `resetover`（**带区块加载重试**，别自己写等区块）。
- `resetover.mcfunction`：`state=2`、标题/说明、旁观者回旁观位、冒险玩家回游戏位、回满血。
- `tick.mcfunction`：淘汰检测示例（到点/死亡 → `died`）。
- `died.mcfunction`：淘汰处理 + 按剩余名次 `win_score` 5/4/3/2/1。
- `testfor_over.mcfunction` + `over/over.mcfunction` + `over/all.mcfunction` + `over/tp.mcfunction`：人数不足以结束、结算标题、派对 `win_score`、`state=100`、5 秒后 `state=0` / `next_game_trigger` / 回等候区。
- `second.mcfunction`：设置重生点 + 每秒调用 `testfor_over`。

> 模板里 `over/` 下的 `over.mcfunction` 与 `all.mcfunction` 都可用；`died.mcfunction` 的 `temp` 计数和 `over.mcfunction` 的 `win_score` 是“先跑通完整流程”的示例——**可以直接保留这套给分方法**（尤其是用户没要求显示完整排名时），不必强行另写排名系统。模板存在的意义是**先把全流程跑通**，玩法逻辑才是你新增的部分。

### 想要具体参照时

| 想要的样子 | 参考游戏 |
|---|---|
| 2 人起、个人计分、限时、静态场地、计时/排名 | `platform_drop`（掉落）或 `sculk`（幽匿潜行） |
| 团队对抗、阵营标签、攻击/受击模拟 | `gemheist`（宝石大劫案） |
| 复杂状态机/多阶段 | `sculk`、`ranch` |

> 结论：**优先 `cp -r debug/sample/a_demo_game_sample ...` 起步**；需要更复杂的排名/清理/设置牌/调试入口时，再去对照上面这些已完成游戏的同名文件。

一个完整游戏模块通常包含：

```
<gameid>/
├─ setup.mcfunction         # 默认配置（由 map_main/setup 每次 /reload 调用；只补默认值）
├─ join.mcfunction          # 加入等候大厅（team join <gameid>、tp 等候区、清状态）
├─ spec.mcfunction          # 对局中/结算中加入者转旁观
├─ trystart.mcfunction      # 开始告示牌/派对调用：人数与管理员校验
├─ start.mcfunction         # 新开一场：state=1、记录参与者 tag、forceload、schedule reset
├─ reset.mcfunction         # 清理上一场并初始化（调用 cleanup/world、reset_board…）
├─ resetover.mcfunction     # 准备倒计时结束→正式开始（state=3、发工具、启动计时）
├─ second.mcfunction        # 每秒逻辑（由 map_main/seconds/<1-4> 调用。1-4可以随便选一个，新游戏需要手动添加。）
├─ tick.mcfunction          # 每 tick 逻辑（由 map_main/main 调用，新游戏需要添加）
├─ over/                    # all.mcfunction（结算+发分）、tp.mcfunction（5s 后回大厅/派对）
├─ rank/                    # calc / cmp / one / pick_best / pick_step / show_all / show_row
├─ cleanup/                 # world（实体/掉落物/交互点）、players（标签/计分/物品/进度）
├─ abort.mcfunction         # 无人可开局时中止
├─ sign/                    # 设置告示牌函数（时间、模式等）
├─ debug/                   # help / status / set_* / force_over / reset …
├─ 玩法子目录/              # 采集、战斗、节点等
└─ leave.mcfunction         # （可选）中途离场清理，由 player:cleartags 调用
```

> **`tick` 和 `second` 不会自动生效**：还要在 `map_main/main.mcfunction` 加一行 `tick` 调用，并在 `map_main/seconds/<1-4>.mcfunction` 里挑一个加一行 `second` 调用（见第 4 节第 2、3 条）。`seconds/1`~`4` 各每秒跑一次，放哪个都行。

## 4. 全局接线清单（漏一条就会“能进不能玩”或“能玩不清理”）

新游戏必须接到下面这些地方，**全部都要改**：

1. **`datapacks/map_main/data/minecraft/function/setup.mcfunction`**
   - `scoreboard objectives add <gameid>.xxx dummy "游戏|说明"`（只 add，不要 remove/re-add，`/reload` 保留进行中的计分）。
   - 末尾追加 `function minecraft:<gameid>/setup`（补默认值）。
2. **`datapacks/map_main/data/minecraft/function/main.mcfunction`**（每 tick 调度）——**新游戏要手动加一行**，放在已有的游戏 tick 调用附近：
   ```mcfunction
   execute if score <gameid>.state state matches 1.. in <dimension> run function minecraft:<gameid>/tick
   ```
   - 不加的话 `<gameid>/tick` 不会被调用（`<gameid>/second` 也因没加第 3 条而不跑），游戏“能开不能动”。
   - `in <dimension>` 只在游戏活跃时调用；维度按你的场地填（`overworld`/`airworld`/`parkourworld`…）；不需要每 tick 跑就省掉这一条，只在 `second` 里做每秒逻辑。
3. **每秒逻辑要加进 `datapacks/map_main/data/minecraft/function/seconds/<1-4>.mcfunction`**——**新游戏要手动加到其中一个文件（1~4 随便选一个，与其它游戏共用即可）**：
   ```mcfunction
   execute if score <gameid>.state state matches 1.. in <dimension> run function minecraft:<gameid>/second
   ```
   - 机制：`main.mcfunction` 每 tick 递增计分项 `tick`，`tick==4/8/12/16` 分别调 `seconds/1`~`seconds/4`，`tick==20..` 调 `second.mcfunction` 并把 `tick` 归零；所以 **1 秒会被拆成 4 份，`seconds/1..4` 各每秒执行一次**，用于分摊每秒命令量。
   - 新游戏把自己的“每秒一次”调用放进 `seconds/1`、`2`、`3`、`4` 中任意一个即可（挑一个不挤的；四个文件都在同一秒里各跑一次，放哪个效果一样，只是负载分摊不同）。
   - 同理不要在 `map_main/second.mcfunction` 里加游戏逻辑；它只负责重置 `tick` 计分项和处理全局每秒项。
4. **快捷开始** `datapacks/map_main/data/minecraft/function/lobby/quickplay/quickplay_lists.mcfunction`：
   ```mcfunction
   function minecraft:lobby/quickplay_info {category:"休闲类游戏",name:"显示名",color:b,join:"function <gameid>/join"}
   ```
   （同 category 条目要连续；游戏 ID 自动分配，不用手写）
5. **小游戏派对** `datapacks/small_games/data/minecraft/function/small_games/total/games/all_total_games.mcfunction`：
   ```mcfunction
   data modify storage minecraft:temp random_games_all.games append value {id:70,name:"§b显示名",prefix:"[休闲游戏]",desc:"一句话介绍",state_var:"<gameid>.state state",start_func:["execute as @a[team=play.total] run function <gameid>/join","function <gameid>/trystart"]}
   ```
   - `state_var` 必须是新版可用的状态项（`<gameid>.state state`），否则派对会以为游戏没结束。
   - 若游戏有多种模式，拆成两个条目，用 `start_func` 先 `scoreboard players set <gameid>.mode board 0/1` 再 join/trystart（参考 finder 的两条：`收集类游戏·彩蛋猎人` / `收集类游戏·采蜜大作战`）。
6. **中途离场清理** `datapacks/utils/data/player/function/cleartags.mcfunction`：
   为中转退出/回大厅的玩家加：
   ```mcfunction
   execute if score <gameid>.state state matches 1..99 if entity @s[tag=<gameid>.play] run function minecraft:<gameid>/leave
   tag @s remove <gameid>.play
   scoreboard players reset @s <gameid>.xxx
   advancement revoke @s only <gameid>/xxx
   ```
   所有跨 tick 保留的玩家标签、计分项、进度都要登记（ADR-0003）。
7. **队伍**（若需要）：在 `datapacks/develop/data/minecraft/function/dev/temp/<gameid>_team.mcfunction` 新建创建函数：
   ```mcfunction
   team add <gameid>
   team modify <gameid> friendlyFire false
   team modify <gameid> collisionRule never
   team modify <gameid> color aqua
   team modify <gameid> prefix [{text:"[G] ",color:"gold"},{text:"游戏名",color:"aqua"},{text:" | ",color:"dark_gray"}]
   ```
   颜色不能与 sidebar 现有颜色相撞（当前已用 `dark_gray`、`dark_red`、`dark_purple`、`black`）；默认从 `aqua`/`gold`/`gray` 里选；交付时告诉用户手动执行。游戏函数只 `team join`/`team modify`，不 `team add`。
8. **文档**：写 `docs/games/<gameid>.md`（简介/进入流程/坐标/计分状态/告示牌/清理/调试入口），有数值配置再写 `docs/data/<gameid>.md`。
9. **自检脚本**（可选但强烈建议）：`debug/scripts/<gameid>_check.py`，检查引用完整、全局接入、坐标、关键规则、编码。写完加一行到 `note.md` 的「检查脚本」表格。

## 5. 常用公共 API（别自己造轮子）

- **管理员开始校验**（`note.md` 通用启动检测）：
  ```mcfunction
  scoreboard players set tmp.canplay board 0
  execute store result score tmp.canplay board run function admin/play/canplay
  execute if score tmp.canplay board matches 0 run tellraw @s ["§c游戏仅管理员可以开始。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
  execute if score tmp.canplay board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
  execute if score tmp.canplay board matches 0 run return 0
  ```
- **管理员设置校验**（告示牌用）：`function admin/setting/canset`，返回 0 就是禁止。
- **组队统一 API**（`join.mcfunction` 开头，多人游戏加这两行）：
  ```mcfunction
  execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"<gameid>",join:"function <gameid>/join",pull:1b}
  execute if score tmp.team.canjoin board matches 0 run return 0
  ```
- **派对给分**：`function minecraft:small_games/total/win_score {score:5}`（仅对带 `tag=play.total` 的派对玩家生效）。结算时必须调用，否则派对不显示得分。**四种现成写法，按需求选一种即可**：
  1. **模板法（最简单，不够分也能用）**：照抄 `debug/sample/a_demo_game_sample/` 的 `died.mcfunction` / `over/over.mcfunction`。
     ```mcfunction
     # died.mcfunction：淘汰时按“剩余冒险玩家人数”给分（0→5, 1→4, 2→3, 3→2, 4→1）
     scoreboard players set game.leftplayer temp 0
     execute as @a[team=<team>,gamemode=adventure] run scoreboard players add game.leftplayer temp 1
     execute if score game.leftplayer temp matches 0 run function minecraft:small_games/total/win_score {score:5}
     execute if score game.leftplayer temp matches 1 run function minecraft:small_games/total/win_score {score:4}
     execute if score game.leftplayer temp matches 2 run function minecraft:small_games/total/win_score {score:3}
     execute if score game.leftplayer temp matches 3 run function minecraft:small_games/total/win_score {score:2}
     execute if score game.leftplayer temp matches 4 run function minecraft:small_games/total/win_score {score:1}
     ```
     无淘汰机制时，`over/over.mcfunction` 直接给剩余冒险玩家统一分值：
     ```mcfunction
     execute as @a[team=<team>,gamemode=adventure] run function minecraft:small_games/total/win_score {score:3}
     ```
  2. **先到先得法（`blockrace` 风格，不需要算分）**：谁先完成/抵达就给谁并发按名次给分，名次 = 已获 `win` 标签者的人数：
     ```mcfunction
     # finish.mcfunction（到达终点/完成时执行，执行者为玩家 @s）
     scoreboard players set game.leftplayer temp 0
     execute as @a[team=blockrace,gamemode=spectator,tag=blockrace.win] run scoreboard players add game.leftplayer temp 1
     scoreboard players operation game.leftplayer.show temp = game.leftplayer temp
     scoreboard players add game.leftplayer.show temp 1
     title @s subtitle {translate:"你是第 %s 名",with:[{score:{name:"game.leftplayer.show",objective:temp},color:gold}]}
     execute if score game.leftplayer temp matches 0 run function minecraft:small_games/total/win_score {score:5}
     execute if score game.leftplayer temp matches 1 run function minecraft:small_games/total/win_score {score:4}
     execute if score game.leftplayer temp matches 2 run function minecraft:small_games/total/win_score {score:3}
     execute if score game.leftplayer temp matches 3 run function minecraft:small_games/total/win_score {score:2}
     execute if score game.leftplayer temp matches 4.. run function minecraft:small_games/total/win_score {score:1}
     tag @s add blockrace.win
     ```
     结算时用 `tag=blockrace.win` 找获胜者展示（`over/over.mcfunction`）：
     ```mcfunction
     execute if entity @a[team=blockrace,tag=blockrace.win] run tellraw @a ["§e获胜者：",{"selector":"@a[team=blockrace,tag=blockrace.win]"}]
     execute as @a[team=blockrace,tag=blockrace.win] run title @s title ["§6你赢了！"]
     ```
     注意 `blockrace` 的分支是 `matches 0..3` 各一档、`matches 4..` 都给 1 分（不设上限）。若同时要“多少名后砍时间”，参考它 `finish.mcfunction` 末尾的 `removetime` 调用。
  3. **只找前几名法（`fishing`/`mining` 风格，推荐用于按分数排序）**：不计算每个人的名次，而是反复取当前最高分、只找前 5 名（后面的名次不管）。核心是三个小函数：
   ```mcfunction
   # calc/per.mcfunction（执行者=待算玩家 @s）：把本玩家分数记到 fishing.tmp，并用 > 操作刷新最高分 fishing.max
   execute store result score fishing.tmp board run clear @s sunflower 0
   scoreboard players operation fishing.max board > fishing.tmp board

   # calc/is_me.mcfunction（执行者=待算玩家 @s）：与当前最高分相等就打 win 标签
   execute store result score fishing.tmp board run clear @s sunflower 0
   execute if score fishing.max board = fishing.tmp board run tag @s add fishing.win

   # calc/highest.mcfunction：在 fishing.tobecalc 玩家中找最高分，并给其打 fishing.win 标签
   scoreboard players set fishing.max board 0
   execute as @a[tag=fishing.tobecalc] run function minecraft:fishing/calc/per
   tag @a remove fishing.win
   execute as @a[tag=fishing.tobecalc] run function minecraft:fishing/calc/is_me
   ```
   结算（`over/timeout.mcfunction`）里 **重复调用 `calc/highest`**，每找到一批就发分、移除其 `tobecalc` 标签（让下一轮跳过已上榜者），依次拿到第 1~5 名：
   ```mcfunction
   # 第一名
   function minecraft:fishing/calc/highest
   tag @a[tag=fishing.win] remove fishing.tobecalc
   execute as @a[tag=fishing.win] run function minecraft:small_games/total/win_score {score:5}
   tag @a[tag=fishing.win] remove fishing.win
   # 第二名：再 function calc/highest 一次 → win_score 4 → 清 tobecalc/win
   # 第三~五名同上，分值 3/2/1；六名以后不再计算
   ```
   注意同分时会一起拿到同一档（并列）；`show_rank.mcfunction` 可用于局中实时显示前三名（同样是反复 `calc/highest` 取前 3）。

4. **完整排名法（`rank/` 目录，如 `platform_drop`/`sculk`/`finder`）**：只有用户明确要求“显示所有玩家完整排名 + 同分并列 + 前 5 名分别 5/4/3/2/1”时才用。要点：`rank/calc` → `rank/one`+`rank/cmp` 算出每个参与者 `rank` → `execute as @a[tag=<play>,tag=play.total,scores={<game>.rank=1}] run function minecraft:small_games/total/win_score {score:5}`（rank 2..5 同理）→ `rank/show_all` 输出排行。

- **时长缩短示例（"超过 N 人完成/满足条件 → 剩余时间缩到 X 秒"）**：`elytra`（飞行大赛）的做法，
  执行者 = 刚完成飞行的玩家（`win.mcfunction`）：
  ```mcfunction
  # win.mcfunction：先数“已经完成飞行的人”只剩几个，按顺序给分
  scoreboard players set elytra.player.win tick 0
  execute as @a[team=elytra,gamemode=spectator,tag=elytra.win_true] run scoreboard players add elytra.player.win tick 1
  execute if score elytra.player.win tick matches ..0 run function minecraft:small_games/total/win_score {score:5}
  execute if score elytra.player.win tick matches 1 run function minecraft:small_games/total/win_score {score:4}
  execute if score elytra.player.win tick matches 2 run function minecraft:small_games/total/win_score {score:3}
  execute if score elytra.player.win tick matches 3 run function minecraft:small_games/total/win_score {score:2}
  execute if score elytra.player.win tick matches 4.. run function minecraft:small_games/total/win_score {score:1}
  # 第 5 位（及更晚）完成的玩家：触发“时间缩短到 30 秒”
  execute if score elytra.player.win tick matches 4.. run function minecraft:elytra/step/full_so_remove_time

  tag @s add elytra.win_true
  gamemode spectator @s
  ```
  ```mcfunction
  # step/full_so_remove_time.mcfunction：时间缩短（只缩一次，已经更短就不动）
  execute if score elytra.time tick matches ..30 run return 0
  scoreboard players set elytra.time tick 30
  tellraw @a[team=elytra] ["§e游戏将在§c30s§e后结束。"]
  execute as @a[team=elytra] at @s run playsound ui.button.click player @s ~ ~ ~ 1 2 1
  ```
  要点：① `elytra.player.win` 是由“已带 `elytra.win_true` 标签的人数”推出来的当前名次（**不用写完整排名**，
  完成即按先到顺序发 `win_score` 5/4/3/2/1）；② 缩短时间的判断是 `if score elytra.player.win tick matches 4..`
  （第 5 个以及之后完成的人都触发，但 `full_so_remove_time` 里 `if time matches ..30 run return 0` 保证只缩短一次）；
  ③ 想让时间缩到别的秒数就把 `30` 换成目标值；想让“第 N 人完成”就缩，把 `matches 4..` 改成对应的 `elytra.player.win` 值
  （该值 = 已经完成的人数；如第 2 人完成 → `matches 1`、第 3 人完成 → `matches 2`）。这种“完成即给分 + 前置人数判断”的写法同样属于简单的**前 5 排名给分**，
  不需要 `rank/` 那一整套。

- **自动刷新状态/清理**参考：
  - 采蜜流程的 `finder/collect/reset.mcfunction`（`datapacks/map_game_3rd/data/minecraft/function/finder/collect/reset.mcfunction`，带 `execute in minecraft:overworld unless loaded <x> <y> <z> run schedule function ... 1s replace` 等区块加载）。
  - `utils` 包的区域重置 API、`cmdtnt` 爆炸模拟、`utils:team/distribute` 分队（详见 `datapacks/utils/README.md`）。
- **清包/回满血**：`function player:full_health` / `function player:clear_effect_and_item`。
- **伤害模拟**：`damage @s <点数> minecraft:force_damage` —— **抗性 25 不免疫 `force_damage`**（见 `rules.md` 第 16 条），可保留常驻抗性 25 保护玩家同时用 force_damage 精确扣血。完整说明、生命值换算（`Health 100`）与进度递归坑见第 11 节。

## 6. 标准流程（照抄的顺序）

状态约定：`<gameid>.state`：0 空闲 / 1 加载或新开 / 2 准备 / 3..99 对局 / 100 结算展示。

1. **添加**（join）：`team join <gameid>` → `clear @s` → `effect clear @s` → `full_health` → 清本游戏残留标签/计分/进度 → `tp` 到等候区 → `playsound`。
2. **开始**（trystart）：本游戏开局中则提示并返回；`state` 1..99 非参与者走 `join`（自动旁观）；100 提示；人数校验（如 `@a[team=<gameid>,gamemode=adventure]` ≥2）；管理员校验；通过后 `function <gameid>/start`。
3. **新开**（start）：`state=1`；`tag @a[team=<gameid>,gamemode=adventure] add <gameid>.play`；清包/清效果；`tp` 到起点并 `gamemode spectator` 等待；`forceload add <区域>`；`schedule function <gameid>/reset 1s replace`。
4. **重置**（reset）：等区块加载 → `cleanup/world` → 清参与者残留 → 恢复场地/节点 → 放置交互实体 → `state=2`、`<gameid>.time = 准备秒数`（如 5）→ 提示“准备中”。
5. **正式开始**（resetover）：准备倒计时归 0 时调用；`state=3`；`time = limit`；给玩家 `gamemode adventure`、`tp` 起点、发初始物品/工具；播标题音效。
6. **每秒**（second）：`state 1`→加载中提示；`state 2`→减准备时间、到 0 调 `resetover`；`state 3..99`→减 `time`、到 0 调 `over`、调用玩法刷新与 HUD；`state 100`→结算展示。
7. **每 tick**（tick）：`state 3..99` 才做对局逻辑；先检查“全员离场→over”；再做交互实体、命中/受伤结算、倒计时、实体清理。
8. **结算**（over）：防重入（`if state == 100 return`）；`state=100`；`cleanup/world` 清实体；参与者转旁观并 tp 旁观位；恢复场地；算排名并给分（**不是强制的排名**：直接用 `debug/sample` 的给分写法，或 `blockrace` 先到先得法，或 `fishing`/`mining` 只找前几名法，或 `rank/` 完整排名法，见第 5 节「派对给分」）；`title`；`schedule over/tp 5s replace`。
9. **5 秒后**（over/tp）：`state=0`；再兜底清理一次 + `reset_board`；`forceload remove`；派对有玩家则 `small_games/total/next_game_trigger`；`cleanup/players`；非派对玩家 `function <gameid>/join` 回等候区。
10. **加入旁观**（spec）：`gamemode spectator @s`；tp 旁观位；提示“你将以旁观者身份观看”。

## 7. 告示牌约定

由用户手动摆放，点击命令需以告示牌为当前位置（`~ ~ ~`），函数就地刷新第二行：

- 开始牌：`/function <gameid>/trystart`
- 时间/设置牌：`/function <gameid>/sign/time`（循环 60/90/120/180 等，并 `data modify block ~ ~ ~ front_text.messages[1] set value [...]` + `data merge block ~ ~ ~ {allow_op_features:1b}`）
- 仅管理员（`admin/setting/canset`）、仅空闲（`<gameid>.state == 0`）可设置。

## 8. 改完必跑的自检

在 `MiniGames/` 下执行（只查工作区改动文件）：

```bash
python debug/scripts/mcfunction_lint.py datapacks          # 命令形状（语法/参数错误）
python debug/scripts/<gameid>_check.py .                   # 你为该游戏写的自检脚本
python debug/scripts/team_split_check.py datapacks         # 若用了分队 API
```

- `mcfunction_lint.py` 查：`tag` 少 add/remove、`scoreboard`/`team` 子命令错、`data modify` 缺路径、括号不配对、`fill/setblock/tp` 参数不足、宏行没有 `$(变量)`。这类错误 `/reload` 时才会以 `Failed to load function` 暴露，引用检查查不到。
- 自定义 `*_check.py` 建议覆盖：函数引用完整（含 `schedule function`）、全局接入（setup/main/second/quickplay/派对/cleartags）、坐标与数值、关键规则、文件 UTF-8 无 BOM + CRLF。
- 静态检查通过后**让用户进游戏验收**（不要自己启动客户端/服务端）。
- 处理 `/reload` 报错时对照：`Whilst parsing command on line N: 错误的命令参数 at position K` → 去对应文件该行检查（常见：宏 `with storage` 后 `work {...}` 中间不能有空格，应为 `work{...}`）。

## 9. 常见坑（血泪清单）

- **宏函数**：`$` 行里每个用到的 `$(key)` 都必须由调用方 `with storage <ns:path> <root>` 提供，缺一个整个函数不执行；`$` 行没有变量会被 MC 拒绝加载。调用 `with storage` 时 `storage 路径` 与 `{SNBT}` 之间**不能有空格**（`storage finder:collect work{k:0}` 可以，`work {k:0}` 报错）。
- **递归循环**：每个递归循环用一个独立计数器（如 `finder.n.step.idx`、`finder.n.harv.idx`），共用同一个会被内层调用覆盖；循环里调用会改索引的函数时尤其注意。
- **坐标/判定**：`tp`/`spawnpoint` 的 yaw/pitch 用具体数字；`execute positioned <方块角>` 后 `@s[distance=..N]` 是脚到角的距离，按需放宽（如 4.5→6.5）。
- **物品耐久**：给有限耐久物品时用组件 `max_damage=<n>,damage=0`（原版交互会自动扣耐久，归零自动损坏），不要另开计分板记录；`unbreakable={}` 会让原版不扣耐久。
- **粒子/音效位置**用 `execute at @s run`；`title` 用 `@s`。
- **进度触发**（`item_used_on_block` 等）：写 `advancement/finder/.../xxx.json`，`rewards.function` 指向函数；函数内第一行先 `advancement revoke @s only <path>` 再处理，否则只触发一次。
- **`/reload` 保活**：setup 里只 `add` 计分项、只补缺失默认值（`execute unless score <x> <obj> matches ... run scoreboard players set ...`），不要覆盖告示牌设置或进行中状态。
- **不破坏原版**：静态场地只 `fill/setblock` 恢复本游戏改过的方块；不要 `team add/remove`。
- **重复/门控**：结算函数开头 `execute if score <gameid>.state state matches 100 run return 0` 防重入；`reset` 开头 `schedule clear minecraft:<gameid>/try_reset` 防残留计划。
- **多人/单队**：单队混战（同队 friendlyFire=true）时枪械/通用过滤器默认会排除同队，需确认目标过滤档。
- **别自己造入口/流程轮子**：`join`/`trystart`/`start`/`try_reset`/`reset`/`resetover`/`over/*`/`second` 这些骨架**直接复制 `debug/sample/a_demo_game_sample/` 再改占位符**；它已含组队 `can_join`、管理员校验、等区块加载重试、派对 `next_game_trigger` 与 `win_score`、全局旁观提示等全套写法。手写容易漏掉某一环。
- **不要为了“有分数”就硬写完整排名**：用户没要求显示所有人完整排名时，照抄模板给分或 `fishing`/`mining` 的前 N 名即可；`rank/` 整套只有在明确要求完整排名时才建。

## 10. 常用命令速查（照抄级，避免反复查 wiki）

> 约定：`<x> <y> <z>` 为坐标；`@s/@a/@p/@e` 为目标选择器；`<obj>` 为计分项；命令里的 `minecraft:` 命名空间通常可省略。

### 计分板 / 变量

- `scoreboard objectives add <obj> dummy "显示名"`：新建计分项（**必须先在 `map_main/setup` 里声明**）。
- `scoreboard players set|add|remove <玩家或#假名> <obj> <值>`：设/加/减；假名建议 `#xxx` 避免撞玩家名。
- `scoreboard players get <name> <obj>`：读值（常与 `execute store result ... run` 连用）。
- `scoreboard players operation <dst> <obj> <op> <src> <obj>`：两边的计分项都必须写全；**不支持直接和数字运算**，要借助 `temp` 板：
  ```mcfunction
  scoreboard players set 20 temp 20
  scoreboard players operation x board /= 20 temp
  ```
  支持的 `op`：`=` `+=` `-=` `*=` `/=` `%=` `>` `<` `><`。
- `scoreboard players reset <name> <obj>`：删条目；批量清用 `scoreboard players set @a[scores={x=1..}] x 0`。
- `scoreboard players enable @a <trigger计分项>`：允许玩家 `/trigger`（触发后记得 reset）。
- 选择器里判断分数写 `@a[scores={obj=1..}]`（区间 `1..`、`..0`、`3..99`，单值 `3`）。
- tellraw/title 里读分数写 `{"score":{"name":"@s","objective":"obj"}}`；假名写 `{"score":{"name":"finder.time","objective":"tick"}}`。

### execute

- `execute as <目标> at @s`：切换执行者与位置；`positioned <x> <y> <z>` 只改位置；`rotated <yaw> <pitch>` / `rotated as <实体>`、`anchored eyes`（从眼睛出发）、`facing entity <目标> eyes|feet` / `facing <x> <y> <z>`。
- 条件子命令（都可加 `if`/`unless`）：
  - `entity <选择器>`：是否存在实体（`if entity @s[tag=finder.play]`）。
  - `score <name> <obj> matches <区间>`：`matches` 关键字不能省。
  - `block <x> <y> <z> <方块>[state]`：方块与状态（`minecraft:bee_nest[honey_level=5]`，也支持 `#tag`）；带 `{NBT}` 可查方块实体。
  - `data entity <目标> <NBT路径>` / `data storage <ns:path> <路径>`：查 NBT（如 `interaction.player`、`SelectedItem.components."minecraft:custom_data".gun_data`、`data storage finder:collect work`）。
  - `items entity @s <槽位> <物品>[组件]`：查物品与组件（槽位 `hotbar.0..8`、`weapon.mainhand/offhand`、`armor.head/chest/legs/feet`、`inventory.0..26`、`container.*`；组件写法 `shears[damage=4]`、`*[custom_data~{finder_tool:1}]`）；方块容器用 `items block <x> <y> <z> container.<n>`。
  - `predicate <ns:path>`：谓词 JSON。
- 存值：`execute store result <score名> <obj>|<entity ...>|<block ...>|<storage ...> run <命令>`；`store success` 存 0/1。
  - 例：`execute store result score @s obj run clear @s diamond 0` → 得到背包里钻石数量（`clear ... 0` 只计数不清除）。
  - 例：`execute store result score x temp run data get entity @s Health 100` → 见第 11 节。
  - 例：`execute store result score x board run random value 1..5`。
- 返回值/提前返回：
  - `execute if ... run return 0`（或 `return run function ...`）提前结束当前函数。
  - `execute if function <fn>`：fn 里 `return 1` 则条件成立。
  - `execute ... run function <fn>`：`run` 后必须有真实命令（`execute ... run` 结尾会解析失败）。
- 位置：`execute in <维度> run ...` 切维度（`minecraft:overworld` / `minecraft:airworld` / `parkourworld` 等）；`execute in <维度> unless loaded <x> <y> <z> run ...` 等区块加载。

### 函数 / 调度

- `function minecraft:<gameid>/xxx` 或 `function <gameid>/xxx`（命名空间 `minecraft` 可省）。
- 宏传参：`function <fn> with storage <ns:path> <root>` / `with entity <目标> <NBT路径>`；给 `$` 行里的 `$(key)` 提供值：字符串直接插入、数字转文本、`true/false`→`1/0`、列表/复合→SNBT。
  - **`storage 路径` 与 `{SNBT}` 之间不能有空格**：`with storage finder:collect work{k:0}` 正确，`work {k:0}` 解析报错（`Whilst parsing command ... 错误的命令参数`）。
  - 缺任何用到的 `$(key)` → 整个函数不执行；`$` 行没有任何 `$(变量)` → 函数拒绝加载。
- `schedule function <fn> <时间> replace`（`1s`、`5s`、`1t`）：到点执行；`replace` 覆盖同名计划；`schedule clear <fn>` 取消。
- `return <整数>` / `return run <fn>` / `return fail`：结束函数并返回（`return` 后必须是 `run ...` 或整数）。
- 递归循环请每个循环用一个独立计分项（`<gameid>.n.<用途>.idx`），不要共用同一个索引。

### 实体 / 方块 / 物品

- `summon <实体> <x> <y> <z> {NBT}`：
  - `interaction`：右键/左键检测；点击者 UUID 写入 `interaction.player`（4 个 int 的 UUID 数组）或 `attack.player`，读到后 `data remove entity @s interaction`；一般 `{width:1,height:1,response:true}`，配 `Tags`。
  - `text_display`：`{text:{...}, billboard:"vertical", view_range:0.6f}` 文字展示。
  - `marker`：无碰撞纯标记（常做节点/坐标锚点）。
  - `item`：掉落物 `{Item:{id:"minecraft:honey_bottle",count:1,components:{...}},Tags:["finder.drop"],PickupDelay:10s}`。
  - `bee`：蜜蜂 `{Tags:["finder.bee"],PersistenceRequired:1b,DeathLootTable:"minecraft:empty",anger_end_time:9223372036854775807L}`，再 `data modify entity ... angry_at set from entity @s UUID` 指定追击目标。
- `setblock <x> <y> <z> <方块>[state]{NBT} replace|keep|destroy`：`replace` 替换并更新方块实体；`destroy` 掉落物品。
- `fill <x1> <y1> <z1> <x2> <y2> <z2> <方块>`（可加 `replace`/`keep`/`destroy`）：重置静态场地用；不要每 tick 大范围 fill。
- `loot give @s loot <ns:path>` / `loot spawn <x> <y> <z> loot <ns:path>` / `loot replace block <x> <y> <z> container.<n> loot <ns:path>`。
- `item replace entity @s <槽位> with <物品>[组件] [数量]`：替换槽位物品（`hotbar.0..8`、`weapon.mainhand/offhand`、`armor.head/chest/legs/feet`、`inventory.0..26`）。
- `clear @s <物品>[组件]` 清除全部；`clear @s <物品> 0` 只计数；`clear @s *[custom_data~{finder_tool:1}]` 按 custom_data 清。
- `advancement revoke @s only <ns:path>`：撤销进度（进度触发型机制每次先 revoke，否则只触发一次）；`advancement grant @s only <ns:path>`。

### 玩家 / 表现

- `tp @s <x> <y> <z> <yaw> <pitch>`；`spawnpoint @s <x> <y> <z> <yaw> <pitch>`（跨维前先 `execute in <维度>`）。
- `gamemode adventure|spectator|survival|creative @s`。
- `effect give @s <效果> <秒> <等级0起> true`（`true` 隐藏粒子）；`effect clear @s [效果]`。
- `tellraw @a[...] ["文本",{"text":"彩色","color":"aqua","bold":true},{"selector":"@s"},{"score":{"name":"@s","objective":"obj"},"color":"yellow"}]`。
- `title @a[...] title|subtitle|actionbar <SNBT 文本组件>`（SNBT 不需要再包引号，如 `{text:"游戏结束",color:"gold"}`）。
- `playsound <音效id> player @s ~ ~ ~ <音量> <音高>`（位置放在 `execute at @s run` 后）。
- `particle <粒子id> <x> <y> <z> ...`。
- `xp set @s 0 levels` / `xp set @s 0 points`。

### 清理 / 选择器

- `kill @e[type=item,tag=xxx]`；`kill @e[type=bee,x=20,y=-45,z=519,dx=128,dy=30,dz=142]`（`x/dx/y/dy/z/dz` 是包围盒：从 (x,y,z) 到 (x+dx,y+dy,z+dz)）。
- `tag @s add|remove <标签>`；`tag @a[team=xxx,tag=!yyy] list`（`tag` 后必须写 add/remove/list）。
- `data get entity @s <NBT路径>`（`Pos[0]`、`UUID[0]`、`Health`、`SelectedItem.components...`）；`data modify storage <ns:path> <路径> set from|value|append|merge|prepend ...`；`data remove ...`。
- `random value <min>..<max>`：返回随机整数（配合 `execute store result score ... run random value 1..5`）；`roll` 会广播结果。
- `forceload add|remove <x1> <z1> <x2> <z2>`：四个参数是 `x1 z1 x2 z2`（不是 x,y,z）。
- `team join <队伍> @s` / `team modify <队伍> friendlyFire false`（只改属性，**不执行 `team add/remove`**）。

## 11. `/damage` 与 `force_damage`（防思维坑）

### 语法

- `/damage <target> <amount> [<damageType>] [at <x> <y> <z>]`
- `/damage <target> <amount> [<damageType>] [by <entity>] [from <cause>]`
- `amount` 是浮点，必须 `>= 0`；`damageType` 省略时默认 `minecraft:generic`。数据包函数里执行无需权限等级。
- 常见用法：
  ```mcfunction
  damage @s 2 minecraft:force_damage
  damage @s 5 minecraft:force_damage by @a[tag=finder.hit.atk,distance=..4.5,sort=nearest,limit=1]
  ```
  `by <entity>` 提供击杀/攻击归属（死亡消息里的来源）。

### `force_damage` 是什么（本仓库自定义伤害类型）

- 定义：`datapacks/map_main/data/minecraft/damage_type/force_damage.json`（`message_id: "generic"`、`exhaustion: 0`、`scaling: "never"`、`effects: "hurt"`）。
- 它挂在三个全局标签里（`datapacks/map_main/data/minecraft/tags/damage_type/`）：
  - `bypasses_armor`：**不受盔甲减免**；
  - `bypasses_cooldown`：**不受受击无敌帧/冷却限制**，连续多次调用都生效；
  - `bypasses_resistance`：**不受抗性提升减免**（包括抗性 25）。
- 所以「常驻抗性 25 保护玩家 + `force_damage` 模拟固定扣血」成立。**不要为了模拟伤害去移除抗性 25**，也别误以为抗性 25 会抵消 `force_damage`。见 `rules.md` 第 16 条与 `note.md` 同款提醒。
- 同样，抗性提升/盔甲/保护等减伤**不会影响进度伤害判定**（进度看的是原始伤害事件，不是最终掉血）；详见本节下方「进度检测 + `damage` 的递归坑」。
- 抗性 25 只用来抵消**原版/环境伤害**（摔落、着火、原版生物攻击等）；模拟伤害统一用 `force_damage` 给固定值。

### 生命值换算（最容易算错）

- 玩家满血 **20 点 = 10 颗心**（半颗心 = 1 点）。`Health` 属性 1.0 = 1 点。
- `execute store result score <x> temp run data get entity @s Health 100` 得到的是 **Health × 100**：满血 2000、10 点 1000、8 点 800、4 点 400、2 点 200。
- 判断“这一击会不会死”比较 `Health*100 <= 伤害点数*100`：
  - 扣 8 点 → `if score hp temp matches ..800 run function .../death/simulate`
  - 扣 4 点 → `matches ..400`
  - 扣 2 点 → `matches ..200`
  顺序必须是：先判死 → 模拟死亡做掉落/复活；没死才 `damage` 扣血。
- 不要写 `data get entity @s Health`（不带乘数会按整数取，精度不够判定）。

### 不要直接 `damage` 致死

- 玩家真正死亡会走原版死亡界面、掉落、重生点、死亡统计等，清理和重置都麻烦。本仓库统一“自己模拟死亡”（转旁观、掉落地上的物品、3 秒后在起点复活）：
  - 参考 `finder/collect/adv/bee_sting.mcfunction`、`finder/collect/combat/apply_one.mcfunction`、`sculk/adv/*.mcfunction`、`ranch/adv/*.mcfunction`。
- 只对“不会致死”的情况直接 `damage`（剩余生命 > 伤害）。

### 进度检测 + `damage` 的递归坑

- `damage` 造成的伤害同样会触发 `minecraft:entity_hurt_player`（受害者）和 `minecraft:player_hurt_entity`（攻击者）进度。**在进度驱动的函数里自己用 `force_damage` 扣血时，必须用类型条件排除 `force_damage`**，否则重复扣血/递归：
  ```json
  "damage": {
    "dealt": { "min": 1.0 },
    "type": { "tags": [ { "expected": false, "id": "force_damage" } ] }
  }
  ```
  `expected: false` = 伤害类型不带该标签；反过来 `expected: true, "id": "#minecraft:is_projectile"` 可只匹配某类伤害（如箭）。
- 进度触发函数的第一行必须 `advancement revoke @s only <ns:path>`，否则玩家拿到该进度后不会再触发；revoke 之后每次命中事件才能连续进函数。
- **抗性提升等减伤效果不影响进度伤害判定**：进度里的伤害条件是看**原始伤害事件**（`dealt`/`taken` 在减伤流程前后各有一份判断口径），玩家身上挂着抗性提升 25、盔甲、保护附魔等**减伤/免疫效果并不会让 `entity_hurt_player` / `player_hurt_entity` 进度不触发**——伤害事件照常发生并进进度，只是实际掉血可能被减到 0。
  - 所以完全可以「全场常驻抗性 25（抵消原版/环境伤害） + 进度检测命中 + `force_damage` 固定扣血」：进度该触发还是触发，扣血由我们精确控制。
  - 反过来说别指望用「加抗性」去挡进度：要过滤某类来源，用 `damage.type` / `source_entity` 条件，而不是减伤效果。
- `dealt` 是**减伤前**的原始伤害值；`taken` 是**减伤后**的实际伤害值。本项目用 `player_hurt_entity` 的 `dealt.min=1.0` 检测“玩家近战命中”——**即原版伤害被抗性 25 抵消为 0，`dealt` 仍是原始值（≥1.0）所以检测照常成立**，命中后固定 `damage 2 force_damage`；用 `source_entity` 限定（如 `minecraft:bee` / `#tag`）与 `player` 的 `entity_tags`（如 `finder.play`）来区分本游戏、本来源。
  - 减伤到 100%（如抗性 V 及以上）也只是让最终掉血为 0，不会让 `dealt` 检测失效——判定「是否命中」看 `dealt`，判定「实际掉多少血」才看 `taken`。
- 原版伤害检测 + 固定 `force_damage` 是本仓库标准套路：
  - 蜜蜂蜇刺：`entity_hurt_player`（`source_entity: minecraft:bee`，排除 `force_damage`）→ 固定扣 8 点；
  - 玩家互击：`player_hurt_entity`（目标为玩家、`dealt.min=1.0`，排除 `force_damage`）→ 命中者打 tag → tick 里找 4.5 格内最近受击者 → 固定扣 2 点。

### 其它注意

- `damage 0`：命令**始终被视为成功造成伤害**（常用于只触发进度/事件而不真的扣血）；别拿它当“检测目标存活”的替代。
- `damage` 只对拥有生命/等效属性的实体有效（玩家、生物）；盔甲架、物品等行为特殊或无效。
- 新增自定义伤害类型：在 `datapacks/map_main/data/minecraft/damage_type/` 加 JSON，并视需要加入 `tags/damage_type/` 的 `bypasses_armor`/`bypasses_cooldown`/`bypasses_resistance` 等标签（参考 `force_damage.json` 与 `player_gun.json`）。
- `damage` 会照常触发受击粒子、音效、击退（依 `damageType` 的 `effects`）；`force_damage` 的 `effects` 是 `"hurt"`。


## 12. 交付时告诉用户的话（模板）

- 需要手动创建的队伍及命令：`/function dev/temp/<gameid>_team`
- 需要手动摆放的告示牌及各牌点击命令
- 没做游戏内验证，请 `/reload` 后进游戏验收
- 新增/修改的入口（快捷开始显示名、派对两个条目等）
