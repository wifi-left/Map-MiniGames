# 记忆配对（memory）数值与数据结构

## 计分板（公共复用：`state` / `board` 只存假名全局数据，个人分数存 `number`；另有两个开局临时计分项）

- `state`：
  - `memory.state`：0 空闲 / 1 场地加载 / 2 开局准备 / 3 回合间过渡 / 4 亮牌展示 / 5 限时配对 / 100 结算展示。
  - `state` / `board` 仅允许假名 holder 存全局状态与数据，**禁存玩家或实体数据**。
- `board`：
  - 可调设置（告示牌循环切换；只补缺失）：
    - `memory.rounds`：每人轮数，`1..3`，默认 `1`；
    - `memory.limit`：单轮翻牌限时（秒），`30/60/90/120`，默认 `60`。
  - 固定配置（只补缺失）：
    - `memory.cfg.show_seconds`：每轮亮牌秒数，默认 `3`；
    - `memory.cfg.prep_seconds`：开局准备倒计时秒数，默认 `5`；
    - `memory.cfg.transition_seconds`：回合间过渡秒数，默认 `3`；
    - `memory.cfg.rev_ticks`：答错展示刻数，默认 `30`（1.5 秒）；
    - `memory.cfg.cd_ticks`：答错冷却刻数，默认 `40`（2 秒）；
    - `memory.cfg.min_players`：最少开始人数，默认 `1`；
    - `memory.cfg.card_pairs`：牌对数，默认 `8`。
  - 运行时：
    - `memory.time`：当前玩家回合剩余秒数；
    - `memory.phase`：准备/过渡/亮牌剩余秒数；
    - `memory.round`：全场回合计数（每次亮牌开始 +1，用于调试/状态显示）；
    - `memory.pairs_left`：当前回合剩余未配对数（8 → 0）；
    - `memory.pcount`：本场参与者人数；
    - `memory.turn.ok`：最近一次 `turn/bind_next` 是否成功绑定下一位玩家（1/0）；
    - `memory.loop.i`、`memory.gen.idx`、`memory.gen.slot`、`memory.roll`：生成/刷新循环与随机临时值；
    - `memory.tmp.i` / `memory.tmp.val` / `memory.tmp.st` / `memory.tmp.pair` / `memory.tmp.pair1` / `memory.tmp.pair2` / `memory.tmp.first` / `memory.tmp.second`：卡牌分派函数与选牌判定临时值；
    - `memory.setting.tmp` / `memory.setting.valid`：告示牌/调试参数校验临时值；
    - `memory.pick.1..8`：8 个牌对抽取到的物品池编号（1..16，同一轮互不重复）；
    - `memory.cnt.1..8`：牌对分配计数（每个牌对恰好分配到 2 个槽位）；
    - `memory.rank.max` / `memory.rank.tmp`：排名逐个取最高分的临时值（参考 `fishing/calc/highest`）。
- `number`：
  - 玩家名 holder：玩家跨回合累计总分（初始 0；配对成功 +1，答错 -1 且最低 0；整场排名唯一依据）。
- `temp`：选牌点击解析 UUID 临时值（`UUID.target.0..3` / `UUID.0..3`，用后即失效）。

### 临时计分项（仅开局 `start` 创建，结束删除；删除计分项会自动清除其所有分数，无需 reset 清理）

- `memory.sel`（dummy，玩家名 holder）：该玩家已选的第一张牌编号（0 表示尚未选牌，1..16 表示已锁定该牌）。
- `memory.cd`（dummy，玩家名 holder）：选牌冷却剩余刻（`1..40`，每 tick 递减到 0；冷却中不能选牌）。
- 生命周期：
  - 创建：`start.mcfunction` 执行 `scoreboard objectives add memory.sel dummy ...` / `memory.cd dummy ...`；
  - 删除：`over/tp.mcfunction`、`abort.mcfunction`、`debug/reset.mcfunction` 执行 `scoreboard objectives remove ...`；分数随删除自动清除；
  - 玩法初始化：开局 `reset/prepare_player.mcfunction` 把参与者置 0，每轮 `round/start.mcfunction` 把参与者置 0，每次绑定下一位（`turn/bind_next`）也置 0。

### 卡牌数据（board 假名 holder，1..16 对应 16 个卡位）

- `memory.card.<i>.pair`：该卡位的牌对编号（1..8，每轮随机分配到 16 个槽位，每个牌对恰好 2 张）。
- `memory.card.<i>.st`：卡牌状态：
  - `0`：盖牌可用（可被选牌）；
  - `1`：已锁定（玩家已选第一张牌，或第二张牌正在判定；翻开显示）；
  - `2`：答错展示中（翻开显示，`rev` 倒计时归零后盖回并解除锁定）；
  - `3`：已配对（保持翻开并永久锁定，不再可选）。
- `memory.card.<i>.rev`：答错展示剩余刻（st=2 时有效，每 tick 递减，≤0 时恢复盖牌并把 st 置回 0）。

## 存储（storage）

- `memory:round items`：当前轮 8 个物品对象列表，下标 0..7 对应牌对 1..8，元素形如 `{id:"minecraft:apple",count:1}`。
- `memory:round cur`：生成/刷新时的当前物品对象临时值（复制到 `item_display` 的 `item`）。

## 物品池（16 种，每轮随机选 8 种不重复作为 8 对牌面）

| 池编号 | 物品 | 池编号 | 物品 |
|---|---|---|---|
| 1 | `minecraft:apple` 苹果 | 9 | `minecraft:gunpowder` 火药 |
| 2 | `minecraft:golden_apple` 金苹果 | 10 | `minecraft:ender_pearl` 末影珍珠 |
| 3 | `minecraft:diamond` 钻石 | 11 | `minecraft:bread` 面包 |
| 4 | `minecraft:iron_ingot` 铁锭 | 12 | `minecraft:coal` 煤炭 |
| 5 | `minecraft:gold_ingot` 金锭 | 13 | `minecraft:string` 线 |
| 6 | `minecraft:emerald` 绿宝石 | 14 | `minecraft:bone` 骨头 |
| 7 | `minecraft:feather` 羽毛 | 15 | `minecraft:slime_ball` 粘液球 |
| 8 | `minecraft:redstone` 红石 | 16 | `minecraft:honey_bottle` 蜂蜜瓶 |

- 抽取方式（`gen/start` → `gen/pick`）：对牌对 `idx=1..8` 反复 `random value 1..16`，命中已用 `pick` 值则递归重抽，未命中则记录并追加对应物品对象到 `items`；保证同一轮 8 个物品不重复。
- 分配方式（`gen/cards_start` → `gen/roll` → `gen/accept`）：对槽位 `1..16` 掷 `random value 1..8`，该牌对计数已达 2 则重新掷，否则记录该槽位 `pair` 并计数 +1；保证 16 张牌恰好为 8 对（每对 2 张）且随机打乱。

## 玩家标签

- `memory.play`：本场参与者快照（`start` 给冒险模式玩家打上，用于计分/清理/排名/在局判定）。
- `memory.current`：当前轮到上场的玩家（冒险模式操作；其余 `memory.play` 玩家旁观模式）。
- `memory.cycle`：本次循环（每位玩家各出场一次）中已经出场过的玩家。
- `memory.hasleft`：仍有剩余轮数的玩家标记（`memory.left.1/2/3` 缺失/存在时同步维护）。
- `memory.left.1` / `memory.left.2` / `memory.left.3`：当前玩家剩余轮数（每完成一回合按 `.3 → .2 → .1 → 完成` 递减并同步 `memory.hasleft`）。
- `memory.clicker`：本 tick 解析出的 interaction 点击者（临时，每次解析前清空）。
- `memory.tobecalc`：尚未结算/公告的候选者（结算与排名公告时逐个取最高分后移除）。
- `memory.win`：本轮取出的最高分并列者（结算/公告发分后移除）。

## 实体数据

- 16 个 `item_display`：标签 `memory.disp`、`memory.disp.<i>`；位置 `(x+0.5, -60.5, z+0.5)`；`item_display:"fixed"`、`billboard:"vertical"`、`brightness:{sky:15,block:15}`、`left_rotation:[0f,0f,0f,1f]`、`scale:0.9`（竖直并跟随玩家视角水平旋转）。
- 16 个 `interaction`：标签 `memory.card`、`memory.card.<i>`；位置 `(x+0.5, -61, z+0.5)`；`width:1.2f,height:1.4f,response:true`；`data:{memory:{card:<i>}}` 记录卡牌编号。
- 盖牌方块：卡牌位 `(x, -61, z)` 的 `minecraft:gray_concrete`（翻牌时 `setblock ... air`，盖回/下一轮/清理时恢复或统一恢复为空气）。

## 状态机与流程

| `memory.state state` | 含义 |
|---|---|
| `0` | 空闲 / 等候区 |
| `1` | 开局加载与清理过渡（`forceload` 等待区块就绪） |
| `2` | 开局 5 秒准备倒计时 |
| `3` | 回合间 3 秒过渡，展示下一位玩家 |
| `4` | 当前玩家回合亮牌展示 3 秒 |
| `5` | 当前玩家回合限时配对（`memory.limit` 秒） |
| `100` | 整场结算展示（5 秒后 `over/tp` 清理并回大厅/派对下一局） |

流程要点：

- 开局：`start` 创建临时计分项 `memory.sel` / `memory.cd`、给冒险模式参与者打 `memory.play`、forceload、等区块后 `reset`；`reset/prepare_player` 重置 `number=0`、`memory.sel/cd=0`，按 `memory.rounds` 给每位参与者发 `memory.left.1/2/3` 与 `memory.hasleft`；`reset` 进入准备倒计时（状态 2）。
- 绑定下一位（`turn/bind_next`）：从在线 `memory.play`、有 `memory.hasleft` 且本轮循环 `!memory.cycle` 的玩家中随机选一位打 `memory.current`；若没有则清空所有人的 `memory.cycle` 后重选（开始本轮循环）；若仍无则 `memory.turn.ok=0` → 整场结算。绑定成功设置 `memory.turn.ok=1`，全员旁观并在 `(-452,-61,232)` 集合，仅 `memory.current` 冒险模式；清空参与者 `memory.sel` / `memory.cd`。
- `turn/next_turn`：调用 `turn/bind_next`，失败则 `over/over`；成功则状态 3、`phase=cfg.transition_seconds` 并展示下一位。
- `round/start`（状态 3 倒计时结束）：确认当前玩家在线（否则重新 `turn/next_turn`）；`memory.round += 1`、`pairs_left=8`、`phase=cfg.show_seconds`、重置 `memory.sel/cd` 与 16 张牌状态、`uncover_all`、重新选物品/洗牌/刷新展示、状态 4。
- `round/play`（状态 4 倒计时结束）：清除残留右键点击 NBT，状态 5，`time=memory.limit`，全体盖牌。
- `round/finish`（状态 4/5）：当前玩家回合结束（全部配对 / 超时 / 当前玩家离场；也用于调试强制结束）。按 `left.1 → 完成、left.2 → left.1、left.3 → left.2` 升序扣减剩余轮数，移除 `memory.current`，调用 `turn/next_turn` 轮转下一位或结算。
- 选牌（`tick`，仅状态 5）：解析 `memory.card` interaction 的 `interaction.player` → `click/handle`；点击者必须是 `memory.current`、`memory.play`、冒险模式；冷却 `memory.cd <= 0`、目标卡 `st=0`。第一张记录 `memory.sel` 并 `st=1` 翻开；第二张读取两张 `pair` 判定：相同 → `number +1`、`pairs_left -1`、两牌 `st=3`，若 `pairs_left <= 0` 立即 `round/finish`；不同 → `number -1`（最低 0）、两牌 `st=2`、`rev=cfg.rev_ticks`、`memory.cd=cfg.cd_ticks`。
- 每 tick 递减冷却（`memory.cd` 1..）与 `st=2` 卡牌 `rev`；`rev<=0` 盖回并 `st=0`。
- 当前玩家离场：`tick` 在状态 3 无 `memory.current` 时重新 `turn/next_turn`；状态 4/5 无 `memory.current` 时 `round/finish`；状态 2..5 无任何 `memory.play` 玩家时提前 `over/over`。
- 排名公告 `show_rank`：在 `round/finish` 当前玩家回合结束后（扣减剩余轮数并移除 `memory.current` 后，若仍有在线参与者带有 `memory.hasleft`）触发；给全部在线 `memory.play` 打 `memory.tobecalc`，反复调用 `rank/highest` 取最高分并列者，输出当前排行榜前 3 名（名次 + 分数 + 玩家），最后清空 `memory.tobecalc` / `memory.win`。
- 结算 `over/over`：状态 100；清理实体/盖牌/掉落物与临时标签；按 `memory.play` 玩家累计 `number` 使用 `rank/highest` 逐轮取最高分并列者，输出第 1~5 名并对 `memory.win` 调用 `minecraft:small_games/total/win_score {score:5/4/3/2/1}`（fishing 式，不使用扫雷的档案 marker/竞争名次计算）；5 秒后 `over/tp` 复原场地、移除 forceload、派对触发下一局、清理玩家、删除临时计分项并让非派对玩家 `join` 回等候大厅。

## 排名与设置规则

- 排名：按 `number` 累计分从高到低（fishing 式 `rank/highest` 逐批取最高分，同分并列一并展示）；不比较用时。
- 回合结束排名公告：每位玩家回合行动结束后显示当前前 3 名（并列同名次），不影响最终结算。
- 每人轮数：`memory.rounds`，告示牌循环 1/2/3，默认 1；每名玩家总共获得该数量的回合。
- 单轮翻牌限时：`memory.limit`，告示牌循环 30/60/90/120 秒，默认 60；在 `round/play` 开始时写入 `memory.time`。
- 亮牌时间固定 3 秒（`memory.cfg.show_seconds`），准备 5 秒，回合间过渡 3 秒。
