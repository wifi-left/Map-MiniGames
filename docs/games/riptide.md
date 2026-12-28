# 激流回旋（riptide）玩法

## 简介

- **人数**：1 人即可开始，1-16+ 名玩家同一条环形水道同时竞速（不限人数上限）。
- **目标**：在 `minecraft:parkourworld` 的环形水道里使用无耐久 **激流 I/II/III/IV 三叉戟**与 **深海探索者 III 靴子**冲刺；每圈必须先经过 **检查点 1 区域**，再回到 **起点/终点区域**才计 1 圈（不限制行动方向）。默认 3 圈、总时限 240 秒；完赛时按完成先后通过 `win_score` 发放派对积分（第 1~5 名依次 5/4/3/2/1，仅 `play.total` 生效），不计算也不显示完整排名。
- **分类**：快捷开始「单多人休闲类游戏」；已登记小游戏派对随机池（id 67，`state_var:"riptide.state state"`）。
- **预建 MC 队伍**：`riptide`（由用户手动执行 `/function dev/temp/riptide_team` 创建；游戏函数不执行 `team add` / `team remove`）。属性：`friendlyFire false`、`collisionRule never`、`color aqua`、前缀 `[G] 激流回旋 | `。
- **相关系统**：单一游戏队伍 + 个人计时竞速（ADR-0003）；公共计分板 `state` / `board` / `number`，不新增 `riptide.*` 计分项。

## 进入与流程

- 加入：`/function riptide/join`（或快捷开始「单多人休闲类游戏」→「激流回旋」/ 小游戏派对）。
- 等候大厅：`parkourworld (642, -41, -108)`（yaw 0）。
- 开始：至少 1 名冒险模式玩家，由管理员/开始告示牌执行 `/function riptide/trystart`（沿用 `admin/play/canplay` 校验）。
- 加载：`riptide/try_reset` 检查 `parkourworld` 起点区块已加载后执行 `reset`（不做全区域 forceload，未加载则每秒重试）。
- 旁观准备（默认 5 秒）：参与者以旁观模式位于起点，起点玻璃等待围墙封闭；倒计时结束后由 `resetover` 切换为冒险模式并发放装备。
- 冒险准备（固定 5 秒，`riptide.state=3`）：玩家处于冒险模式、已拿到三叉戟、靴子与返回检查点物品，但起点玻璃围墙仍封闭，每局计时尚未开始；每秒 actionbar 倒计时，结束后由 `race_start` 用 `fill air replace glass` 打开起点两侧玻璃墙，进入正式比赛（`riptide.state=4`）、按设置时长（默认 240 秒）开始计时。
- 正式出发：`race_start` 打开玻璃墙并提示“开始！”，所有参与者从同一起点同时出发。
- 计圈：`tick` 每 tick 检测玩家是否在检查点 1 区域（`x 640..643、y -47..-41、z -226..-216`）与起点/终点区域（`x 640..642、y -47..-41、z -1..9`）。进入检查点区域打上 `riptide.checkpoint` 标签并显示 title（空标题）+ 带样式 subtitle“你已到达检查点”；进入终点区域且带有 `riptide.checkpoint` 标签时移除该标签、`@s number` 圈数 +1 并显示 title（空标题）+ 带样式 subtitle“你已完成第 x 圈”；未到检查点进入终点不计圈并提示。圈数达到设置值后打上 `riptide.finish` 标签、立即用共享 `riptide.elapsed` 播报“完赛！用时 X 秒”、转旁观并清理装备；已完赛玩家继续看到“已完赛 · 剩余时间”的 actionbar 提示。
- 复位：场地有墙，不做出界检测，也不做自动卡住检测；玩家使用物品栏中的“返回检查点”物品（`paper` + `clock` 图标，`consumable={consume_seconds:1,...}`，长按 1 秒主动使用）返回记录点。消耗后由 `kit/ensure` 自动补发。使用后若本圈已到达检查点则传回 `642 -46 -221 90 0` 并保留 `riptide.checkpoint` 标签，否则传回起点 `641 -46 4 -90 0`；已计圈数不变。使用通过进度 `minecraft:consume_item` 检测（`advancement/riptide/use_reset.json` → `riptide/reset/use_item`）。
- 收尾：总时限到点结算；**仍在参赛（`team=riptide` 且 `gamemode=adventure`）的玩家数量 ≤0 时立即提前结算**（即全部参与者完赛或离场）；另有超过 3 人完赛（至少 4 人）且仍有未完成者时，若剩余时间 >30 秒缩短为 30 秒收尾。完赛时立即按完成先后发放派对积分（第 1~5 名依次 5/4/3/2/1，仅 `play.total` 生效）；5 秒后返回等候大厅或触发派对下一局。
- 中途加入：自动旁观当前对局，下一场可参加。中途离开（`/trigger hub`）时大厅会把玩家移出 `team=riptide`，并由大厅清理物品/效果、`player:cleartags` 兜底清理 `riptide.*` 标签、`number` 与进度；掉线玩家下一 tick 起不在 `@a` 中。`tick`/`second` 按在线 `team=riptide,gamemode=adventure` 统计仍在参赛人数并自动提前结算。

## 场地坐标（`minecraft:parkourworld`）

> 所有坐标、检测、传送与 `fill` 均在 `execute in parkourworld` 下执行；静态场景不破坏方块、不做 clone；每 tick 清理玩家周围 5 格内掉落物；仅对起点玻璃墙相关的小区块（`640 -1 643 9`，约 2 个区块）做重置用 forceload，`over/tp` 与中止时移除。

| 项 | 坐标 |
|---|---|
| 等候大厅出生点 | `642 -41 -108`（yaw 0） |
| 场地边界 | `x 514..769、y -64..-28、z -236..19`（不做全区域 forceload；有墙，不做边界检测） |
| 起点/终点区域 | `x 640..642、y -47..-41、z -1..9` |
| 玩家起点 / 等待 / 旁观位置 | `641 -46 4`（yaw -90，pitch 0） |
| 检查点 1 区域 | `x 640..643、y -47..-41、z -226..-216` |
| 检查点 1 复位位置 | `642 -46 -221`（yaw 90，pitch 0） |
| 起点玻璃等待围墙 | `fill 640 -41 -1 640 -47 9 glass replace air`；`fill 643 -47 9 643 -41 -1 glass replace air` |
| 开始后打开围墙 | 同坐标 `air replace glass` |

## 装备与保护

- 开局、重生与每秒检查自动补发（`second` 中 `kit/ensure` 使用 `items entity @s minecraft:player_inventory ...` 判断是否缺少物品，缺什么补什么；允许玩家自由切换四把三叉戟）：
  - 无耐久 **激流 I 三叉戟**（`trident[unbreakable={},enchantments={riptide:1},item_name="激流三叉戟 I",custom_data={riptide_tool:1,riptide_tier:1}]`）；
  - 无耐久 **激流 II 三叉戟**（`trident[unbreakable={},enchantments={riptide:2},item_name="激流三叉戟 II",custom_data={riptide_tool:1,riptide_tier:2}]`）；
  - 无耐久 **激流 III 三叉戟**（`trident[unbreakable={},enchantments={riptide:3},item_name="激流三叉戟 III",custom_data={riptide_tool:1,riptide_tier:3},use_cooldown={seconds:5,cooldown_group:"riptide:trident3"}]`，使用后有 **5 秒冷却**）；
  - 无耐久 **激流 IV 三叉戟**（`trident[unbreakable={},enchantments={riptide:4},item_name="激流三叉戟 IV",custom_data={riptide_tool:1,riptide_tier:4},use_cooldown={seconds:10,cooldown_group:"riptide:trident4"}]`，使用后有 **10 秒冷却**）；
  - 无耐久 **深海探索者 III 靴子**（`leather_boots[unbreakable={},enchantments={depth_strider:3,binding_curse:1},dyed_color=5636095,item_name="深海探索者 III 靴子",custom_data={riptide_boots:1}]`，带绑定诅咒），放在 `armor.feet`；
  - **返回检查点物品**：`minecraft:paper[item_model="minecraft:clock",item_name="§e返回检查点 §7- 长按1秒使用",lore=["§7返回上一检查点；未到达检查点则返回起点"],max_stack_size=1,consumable={consume_seconds:1,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={riptide_reset:1}]`（长按 1 秒使用，消耗后自动补发）。
- 玩家保护：每秒刷新 `resistance 25`（抗性提升 25）与 `water_breathing`（水下呼吸），防止溺水、环境与意外伤害；玩家碰撞关闭（`collisionRule never`）可互相穿过；无玩家间伤害与主动干扰。
- 玩家为冒险模式：不能破坏/放置方块，只能靠三叉戟激流在水道中机动。

## 计圈、计时与给分

- 圈数记录在公共计分板 `number`（`@s number`，只清 `team=riptide`）；检查点进度用标签 `riptide.checkpoint`；完赛状态用标签 `riptide.finish`；完赛用时不在个人身上存储，完赛瞬间直接读共享 `riptide.elapsed` 播报；不新增 `riptide.*` 计分项。
- 圈数设置默认 3，告示牌循环 **1/2/3/5** 圈；每局时长默认 240 秒，时长告示牌循环 **3/4/5/6/7/8 分钟**（180/240/300/360/420/480 秒）；全部参与者完赛/离场（仍在参赛冒险模式玩家 ≤0）立即结算，超过 3 人完赛（至少 4 人）且尚有未完成者时若剩余 >30 秒缩短至 30 秒收尾。
- 小游戏派对给分：玩家完成全部圈数时按“此前已完赛人数”判断完成先后，前 5 名依次调用 `minecraft:small_games/total/win_score {score:5/4/3/2/1}`（类似 `elytra` 的完成即给分逻辑；仅带 `play.total` 的派对玩家生效）。未完成者不发分。

## 告示牌

告示牌由用户手动摆放，点击命令以告示牌为执行位置（`~ ~ ~`）；仅管理员（`admin/setting/canset`）且游戏空闲（`riptide.state=0`）时可设置，并就地刷新第二行文本。

| 告示牌 | 点击命令 | 循环值（默认） |
|---|---|---|
| 开始告示牌 | `/function riptide/trystart` | 至少 1 人 |
| 时长设置牌 | `/function riptide/sign/time` | 3 / 4 / 5 / 6 / 7 / 8 分钟（180/240/300/360/420/480 秒，默认 240） |
| 圈数设置牌 | `/function riptide/sign/laps` | 1 / 2 / 3 / 5 圈（默认 3） |

## 重置与清理

- 静态场地：不做 clone、不做全区域 forceload、不破坏方块；每 tick 清理玩家周围 5 格内掉落物。
- `cleanup/world`：清理场地内（边界盒）掉落物与三叉戟实体，并用 `fill glass replace air` 恢复起点玻璃等待围墙。
- `cleanup/players`：清空玩家物品栏（含返回检查点物品）、靴子槽位、效果、全部 `riptide.*` 标签、当前队伍 `number` 圈数与相关进度。中途 `/trigger hub` 由大厅 `clear`/`effect clear` 与 `player:cleartags` 兜底清理；掉线玩家离线不执行命令，剩余对局由 `tick`/`second` 自动修正并提前结算。
- 回合/重开/结束：`reset` 重置 `number` 圈数、检查点/完赛标签、共享板值与起点玻璃围墙；`over/tp` 5 秒后清理（仅清 `team=riptide` 的 `number`）并返回大厅/派对下一局。

## 调试入口

调试入口位于 `minecraft:riptide/debug/*`，与正式流程隔离（仅在手动调用时执行，不改变正常结算/重置逻辑）：

| 命令 | 作用 |
|---|---|
| `riptide/debug/help` | 列出全部调试入口 |
| `riptide/debug/status` | 查看状态/剩余时间/已用时间/圈数/参与者标签进度 |
| `riptide/debug/set_laps {laps:5}` | 设置圈数（1/2/3/5，非法值回落 3） |
| `riptide/debug/set_time {seconds:10}` | 设置当前剩余秒数 |
| `execute as <玩家> run function riptide/debug/set_lap {lap:2}` | 设置玩家完成圈数（写入 `@s number`） |
| `execute as <玩家> run function riptide/debug/set_cp {cp:1}` | 设置玩家当前检查点标签（0/1） |
| `execute as <玩家> run function riptide/debug/force_finish` | 强制玩家完赛并标记（不存储用时） |
| `execute as <玩家> run function riptide/debug/give_kit` | 给玩家补发统一装备 |
| `riptide/debug/force_over` | 强制结算当前对局 |
| `riptide/debug/reset` | 清场重置并让玩家回等候大厅 |

## 自检

- 改完后运行：`python debug/scripts/mcfunction_lint.py datapacks` 与 `python debug/scripts/riptide_check.py .`。
- 未在游戏内自动验证，请 `/reload` 后进游戏按验收清单（spec 的 Testing Decisions）手动验收。
