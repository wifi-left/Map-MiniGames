# 激流回旋（riptide）数据与配置

> 配套玩法说明见 [docs/games/riptide.md](../games/riptide.md)。数值与默认配置集中在 `datapacks/map_game_3rd/data/minecraft/function/riptide/setup.mcfunction`（`board` 假名），接受验收后可在此调整。

## 场地与固定坐标（`minecraft:parkourworld`）

- 等候大厅：`642 -41 -108`（yaw 0）。
- 起点/终点区域：`x 640..642、y -47..-41、z -1..9`；玩家起点 / 等待 / 旁观：`641 -46 4`（yaw -90）。
- 检查点 1 区域：`x 640..643、y -47..-41、z -226..-216`；检查点复位：`642 -46 -221 90 0`。
- 场地边界：`x 514..769、y -64..-28、z -236..19`；不做全区域 forceload（仅 `forceload add 640 -1 643 9` 加载起点玻璃墙重置所需小区块，`over/tp` / `abort` / `debug/reset` 移除）。场地有墙，不做边界检测。
- 起点玻璃等待围墙（重置/结束恢复，开始后打开）：
  - `execute in parkourworld run fill 640 -41 -1 640 -47 9 glass replace air`
  - `execute in parkourworld run fill 643 -47 9 643 -41 -1 glass replace air`
  - 开始后：`air replace glass`（同坐标）。

## 计分项与标签

只使用公共计分板 `state` / `board` / `number`，不新增任何 `riptide.*` 计分项（`map_main/setup` 中主动 `remove` 旧项）。

| 计分项 | 含义 |
|---|---|
| `riptide.state state` | 0 空闲 / 1 加载 / 2 旁观准备 / 3 冒险准备（固定 5 秒）/ 4 正式比赛 / 100 结算展示 |
| `number`（玩家） | 当前已完成圈数（公共小游戏计分板；重置/清理仅处理 `team=riptide`） |
| `riptide.laps board` | 圈数设置（1/2/3/5，默认 3；告示牌 `sign/laps`） |
| `riptide.cfg.prep board` | 旁观准备倒计时秒数（默认 5） |
| `riptide.limit board` | 每局时长设置（180/240/300/360/420/480 秒，默认 240；告示牌 `sign/time`） |
| `riptide.time board` | 当前剩余秒数（4 人完赛时缩短为 30） |
| `riptide.elapsed board` | 本局已用秒数（完赛瞬间直接用于播报，不写个人计分项） |
| `riptide.prep board` | 旁观准备倒计时剩余秒数 |
| `riptide.adprep board` | 冒险模式准备倒计时剩余秒数（固定 5 秒） |
| `riptide.finish.count board` | 当前完赛人数（每秒统计，用于超过 3 人完赛的 30 秒收尾判断） |
| `riptide.finish.tmp board` | 完赛瞬间统计此前已完赛人数，用于完成先后给分（5/4/3/2/1） |
| `riptide.active board` | 仍在参赛的冒险模式参与者数量（每秒统计；`<=0` 时立即提前结算） |
| `riptide.pcount board` | 当前参与者数量（每秒统计） |

- 已删除旧计分项：`riptide.lap`、`riptide.cp`、`riptide.finish`、`riptide.ftime`、`riptide.rank`、`riptide.px`、`riptide.py`、`riptide.pz`、`riptide.stuck`。
- 派对给分（`lap/at_finish`，类 `elytra` 完成即给分）：玩家完成全部圈数时统计此前已完赛标签人数（`@a[team=riptide,tag=riptide.finish]`），依次调用 `minecraft:small_games/total/win_score {score:5/4/3/2/1}`；仅带 `play.total` 的派对玩家生效。未完成者不发分，不再排名。
- 完赛收尾（`step/finish_count`）：统计仍在参赛的冒险模式参与者 `active`（`@a[team=riptide,gamemode=adventure]`），`active <= 0` 时立即调用 `over/over` 提前结算；否则超过 3 人完赛（`finish.count >= 4`）且 `time > 30` 时把 `time` 设为 30 并提示。`tick` 每 tick 也用同一条件兜底提前结算；状态 2（旁观准备）`team=riptide` 无在线成员时、状态 3（冒险准备）无在线 `gamemode=adventure` 参赛者时也在 `tick` 中立即提前结算，`race_start` 同样按冒险模式参赛者判定。
- 计时归属：旁观准备（`state=2`）与冒险准备（`state=3`，固定 5 秒）均不计入 `time` / `elapsed`；`state=4` 由 `race_start` 打开玻璃墙后才把 `time` 设为 `limit`、`elapsed` 从 0 开始计。
- 复位方式：有墙不做出界检测，也没有卡住检测；玩家使用快捷栏“返回检查点”物品（1 秒 consumable）主动复位。进度检测使用 `minecraft:consume_item`（`advancement/riptide/use_reset.json`，条件 `team=riptide` + `paper` + `custom_data="{riptide_reset:1}"`），奖励函数 `riptide/reset/use_item`：先 `advancement revoke`，本圈有 `riptide.checkpoint` 标签则回 `642 -46 -221 90 0` 并保留标签，否则回 `641 -46 4 -90 0`；不重置 `number` 圈数，并立即调用 `kit/ensure` 补发消耗物品。

## 装备配置（`kit/ensure.mcfunction`）

| 装备 | 物品与组件 | 识别标记 |
|---|---|---|
| 激流 I 三叉戟 | `trident[unbreakable={},enchantments={riptide:1},item_name="激流三叉戟 I",custom_data={riptide_tool:1,riptide_tier:1}]` | `riptide_tier:1` |
| 激流 II 三叉戟 | `trident[unbreakable={},enchantments={riptide:2},item_name="激流三叉戟 II",custom_data={riptide_tool:1,riptide_tier:2}]` | `riptide_tier:2` |
| 激流 III 三叉戟 | `trident[unbreakable={},enchantments={riptide:3},item_name="激流三叉戟 III",custom_data={riptide_tool:1,riptide_tier:3},use_cooldown={seconds:5,cooldown_group:"riptide:trident3"}]`（5 秒冷却） | `riptide_tier:3` |
| 激流 IV 三叉戟 | `trident[unbreakable={},enchantments={riptide:4},item_name="激流三叉戟 IV",custom_data={riptide_tool:1,riptide_tier:4},use_cooldown={seconds:10,cooldown_group:"riptide:trident4"}]`（10 秒冷却） | `riptide_tier:4` |
| 深海探索者 III 靴子 | `leather_boots[unbreakable={},enchantments={depth_strider:3,binding_curse:1},dyed_color=5636095,item_name="深海探索者 III 靴子",custom_data={riptide_boots:1}]` | `riptide_boots:1`（`armor.feet`） |
| 返回检查点物品 | `minecraft:paper[item_model="minecraft:clock",item_name="§e返回检查点 §7- 长按1秒使用",lore=["§7返回上一检查点；未到达检查点则返回起点"],max_stack_size=1,consumable={consume_seconds:1,animation:"none",has_consume_particles:false,on_consume_effects:[],sound:"minecraft:item.book.page_turn"},custom_data={riptide_reset:1}]` | `riptide_reset:1`（`minecraft:player_inventory`） |

- 每秒在 `second` 中对 `gamemode=adventure` 的参赛玩家执行 `kit/ensure`，缺什么补什么；判断是否缺少使用 `execute unless items entity @s minecraft:player_inventory ...`（三叉戟按 `riptide_tier:N`、复位物品按 `riptide_reset:1`），靴子判断 `armor.feet`；复位物品使用后（`reset/use_item`）立即补发。

## 标签

- 玩家：本场参与者由 `team=riptide` 与 `gamemode`（`adventure` 参赛中 / `spectator` 已完赛或旁观）区分，不使用参与者标签。
- 进度标签：`riptide.checkpoint`（本圈已到达检查点）、`riptide.finish`（已完赛）；区域边缘检测标签：`riptide.in_cp`（在检查点区域内）、`riptide.in_finish`（在终点区域内，开局/回起点复位时预打避免误提示）。
- 全部在 `cleanup/players`、`over/over`、`join`、`reset`、`resetover` 中清理；中途 `/trigger hub` 由大厅清包与 `player:cleartags` 兜底清理标签、`number` 与进度，掉线与提前结算由 `tick`/`second` 自行处理。

## 调试入口与宏

- 调试函数位于 `riptide/debug/*`，使用 `$` 宏参数（`laps/seconds/lap/cp`）；所有 `$` 行均含 `$(变量)`。
- `debug/help` 列出全部入口；`debug/status` 查看状态与当前执行者进度（圈数读 `number`，检查点/完赛读标签）。
