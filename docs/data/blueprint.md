# 蓝图筑造（blueprint）数据

> 玩法文档见 [`docs/games/blueprint.md`](../games/blueprint.md)。

## 一、场地坐标（overworld）

| 项目 | 坐标 / 值 |
|---|---|
| 等候大厅出生点 | `/tp @s -503 -45 288 0 0` |
| 源模板区域（克隆源，不占 16 台） | `(-555,-54,300) ~ (-526,-44,318)`（30×11×19） |
| 源建造区 | `x -538..-532, y -52..-46, z 306..312`（7×7×7，中心 `(-535,-52,309)`） |
| 源参考区 | `x -549..-543, y -52..-46, z 306..312`（锚点 `(-549,-52,306)`） |
| 4×4 阵列锚点 | `(-562,-54,301)` 为第 1 台 x 最大 / z 最小边界；阵列朝 x-、z+ 扩展，列步进 -34、行步进 +23 |
| 第 n 台（c=列0..3, r=行0..3）最小角 | `(-591-34c, -54, 301+23r)` |
| 各台建造区最小角 | `(-574-34c, -52, 307+23r)`（最大角 = +6） |
| 各台参考区最小角 | `(-585-34c, -52, 307+23r)`（最大角 = +6） |
| 各台玩家站位中心 | `(-571-34c, -52, 310+23r)`（面向 -x 参考区） |
| 旁观/排队矩阵中心 | `(-627.5, -30, 344.5)`（`gamemode spectator`） |
| forceload 范围 | `x -693..-562、z 301..388`（`/forceload add -693 301 -562 388`） |
| 档案 marker 存放点 | `(-627, -30, 344)`（位于 forceload 范围内） |

- 建造台槽位编号：`slot = 0..15`，`c = slot % 4`、`r = slot / 4`，由 `blueprint/station/coords` 按公式计算并写入 `storage blueprint:tmp st`。
- 所有重置/换图/离场清理均同时清空建造区与参考区（`blueprint/station/clear_all` 共 32 条 fill，`blueprint/station/clear_both` 为单台双区域宏）；另外每台站体内走道（y -52..-46，距站体外墙内缩 1 格，排除建造区与参考区）会清理玩家越界放置的混凝土（`blueprint/station/clear_overflow` / `clear_overflow_all`，波次进行中每秒仅对冒险模式活跃玩家（`team=blueprint,gamemode=adventure`）清理一次，换图/离场/波次结束/整场清理时兜底清理）。

## 二、样板库与结构模板

| 项目 | 值 |
|---|---|
| 结构命名空间 | `minecraft:blueprint/<id>` |
| 结构文件路径 | `datapacks/map_game_3rd/data/minecraft/structure/blueprint/<id>.nbt` |
| 统一尺寸 | 7×7×7；未使用位置为空气；可能不含空气（masked），加载前必须先 fill 清空参考区 |
| 当前清单（`storage blueprint:data samples`） | `cookie`（曲奇）、`small_sandbox`（小沙盒）、`smile`（笑脸）、`watermelon`（西瓜）、`anchor`（锚点）、`character_a`（字母A）、`character_e`（字母E）、`character_g`（字母G）、`character_i`（字母I）、`character_m`（字母M）、`character_m_yellow`（黄色M）、`character_n`（字母N）、`grass_block_flat`（草方块）、`idk_what_1`（未知1）、`melon`（甜瓜）、`plugins`（插件）、`purple_flower`（紫花）、`red_flower`（红花）、`traffic_light`（红绿灯） |
| 选取规则 | 当前纯随机，允许重复；由非宏 `random value 0..999999` + 游戏刻 `time query gametime` 扰动后对样板数量取模抽取，`sample/get` 宏按 0 起始下标读取清单 |
| 加载流程 | `station/coords` → `fill` 清空建造区与参考区 → 随机抽取 → `place template minecraft:blueprint/<id> <参考区最小角>` |

扩充样板只需新增结构文件并在 `blueprint/setup` 的 `samples` 清单追加 `{id,name}`，`blueprint.sample.count` 自动从清单长度计算，游戏逻辑无需改动。

## 三、材料与白名单

| 槽位 | 物品 | 说明 |
|---|---|---|
| hotbar.0..7 | `white_concrete`、`black_concrete`、`red_concrete`、`lime_concrete`、`yellow_concrete`、`green_concrete`、`light_blue_concrete`、`purple_concrete` | 规格规定的 8 种混凝土，每 tick 自动补满至 64；主手 `mining_efficiency +5`、`block_interaction_range +4`；`tool` 为挖掘 `#blueprint:building_blocks` 的正确工具（speed 100.0，correct_for_drops false 不掉落） |
| hotbar.8 | `brown_concrete` | 兼容现有 `cookie` / `small_sandbox` 样板中的棕色混凝土补充格；同样带主手 `mining_efficiency +5`、`block_interaction_range +4` 与 `tool` |

- 所有材料带 `custom_data={blueprint_block:1}`、`can_place_on=[{blocks:"#blueprint:building_blocks"},{blocks:"#wool"}]`、`can_break=[{blocks:"#blueprint:building_blocks"}]`，并隐藏 `can_place_on` / `can_break` 提示；`tool={rules:[{blocks:"#blueprint:building_blocks",speed:100.0,correct_for_drops:false}],default_mining_speed:1.0,damage_per_block:0}` 使其成为挖掘建筑方块的正确工具且破坏不掉落物品；活跃上场玩家周围 8 格内的物品实体由 `blueprint/item/kill_near` 每 tick 清理（仅 `team=blueprint,gamemode=adventure`，旁观者不清理；`kill_drops` 仅保留给波次/整场清理）。
- 方块标签 `#blueprint:building_blocks`：`data/blueprint/tags/block/building_blocks.json`，包含上述 8 种混凝土及 `brown_concrete`。
- 玩家始终保持冒险模式，常驻急迫 IV（`haste` amplifier 3），不开放飞行；无伤害/无饥饿复用全图公用逻辑，本游戏仅每秒给队伍 `resistance` 保护，并为冒险模式玩家刷新 `haste`（急迫 IV）与 `jump_boost`（跳跃提升 V，2 秒）。

## 四、流程与状态机

| `blueprint.state state` | 含义 |
|---|---|
| `0` | 空闲 / 等候大厅 `(-503,-45,288)` |
| `1` | 新开一场：forceload 加载场地并等待区块就绪（`tick/loading` 检查关键区块已加载） |
| `2` | 第一波 5 秒准备倒计时（`blueprint.cfg.prep_ticks=100`） |
| `3` | 波次进行中（计时、材料补给、掉线检测、7×7×7 判定） |
| `4` | 波次间 5 秒过渡（展示当前累计排名；准备下一波；`cfg.transition_ticks=100`） |
| `100` | 最终结算展示（5 秒后 `over/tp` 清理并回大厅/触发派对下一局） |

1. 加入：`blueprint/join` → `team join blueprint`、冒险模式、传送到等候大厅、发标题/简介、清物品/效果/本模块状态；若对局进行中则 `queue/add` 排入下一波并旁观。
2. 开始：`trystart` 统计 `@a[team=blueprint,gamemode=adventure]` ≥1 且通过 `admin/play/canplay` → `start`（state=1、forceload add）→ 区块就绪后 `start/begin`。
3. `start/begin`：清场 `cleanup/all` → 为队伍内冒险模式玩家初始化 `blueprint.slot=-1`、`blueprint.q=0` → `wave/assign_initial` 分配前 16 人为第一波 → 其余 `queue/add`（写 `blueprint.q>=1`）→ `station/clear_all` → 第一波 `wave/prepare_player`（传送到站位并提前建立 `pending` 档案 marker）→ state=2、准备倒计时。
4. 准备结束：`wave/start` → state=3、波次号 +1、`wave/start_player` 激活档案（`archive/activate` 移除 `pending`）、发 8(+1) 格材料、急迫 IV。
5. 波次中每 tick：`tick/play` 先执行 `marker_online` 停用离场/掉线档案并清空建造台、`prune` 移出重连残留玩家；再计时；无上场玩家提前 `wave/end`；`tick/check` 对 16 台执行 `if blocks <build> <ref> all`，相同则 `complete`。准备/过渡阶段由 `tick/reconcile` 每 tick 做同样的对账。
6. `complete`：完成数 +1、记录 `blueprint.elapsed`、同步档案、音效+标题反馈、`station/load_sample`（同时清空建筑区与参考区后随机加载下一张）。
7. 波次结束：`wave/end` → state=4；当前波次玩家 `end_player` 归档/停用档案并转为旁观；`station/clear_all` 清空 16 台建筑区与参考区；`rank/display_wave` 展示当前累计排名；`queue/prepare_batch` 按 q 先进先出取至多 16 人准备下一波。
8. 过渡结束：`tick/transition` → 有下一波则 `wave/start`，否则 `over/over`。
9. 最终结算：`over/over` → state=100；清场/归档/转旁观、`rank/display_over`、5 秒后 `over/tp`；`over/tp` 清理全部（含 forceload remove、档案 marker、当前队伍玩家计分/材料），非派对玩家 `join` 回等候大厅，派对玩家触发 `small_games/total/next_game_trigger`。
10. 跳过/全员离队：`tick.mcfunction` 在 state 2..4 检测到 `@a[team=blueprint]` 为空时立即走 `over/over`；所有结算/清理/排名/自查只作用于 `team=blueprint` 玩家，已通过派对移到 `play.total` 的玩家不会被发分、传送或清物品。

## 五、玩家标签与计分项

| 类型 | 名称 | 用途 |
|---|---|---|
| MC 队伍 | `team=blueprint` | 本场参与者（加入/等待/上场均在队伍中；跳过时由派对移出队伍即视为离队） |
| 计分项 | `blueprint.slot` | 建造台槽位 0..15（玩家与 marker）；`0..15` 即当前波次/准备中的上场玩家，`-1` 为开局待分配，`reset` 为排队/非上场 |
| 计分项 | `blueprint.q` | 等待队列顺序号；`>=1` 即队列成员，`0` 为开局待分配，`reset` 为非队列 |
| 实体标签 | `blueprint.pending` | 档案 marker 已提前建立但尚未正式上场（不计入排名；`activate` 时移除） |
| 标签 | `blueprint.selftag` | 排名自查临时标记（调用内立即移除） |
| 标签 | `blueprint.dbg.viewer` | 调试输出临时标记（调用内立即移除） |
| 计分项 | `blueprint.idx` | 档案编号（玩家与 marker 对应） |
| 计分项 | `blueprint.slot` | 建造台槽位 0..15（玩家与 marker） |
| 计分项 | `blueprint.done` | 完成数 |
| 计分项 | `blueprint.time` | 完成最后一张时的波次内用时（tick；0 视为未完成） |
| 计分项 | `blueprint.sample` | 当前样板序号（1..样板数量） |
| 计分项 | `blueprint.rank` | 结算名次 |
| 计分项 | `blueprint.q` | 等待队列顺序号 |
| 计分项 | `blueprint.active` | 档案 marker 当前是否在场（掉线检测用） |

不再使用跨 tick 的玩家定位/角色标签（`session`/`wave`/`queued`/`played` 已移除），参与者/波次/队列全部由 `team=blueprint` 与 `blueprint.slot`/`blueprint.q` 计分数值定位；跨 tick 玩家计分项在 `player:cleartags` 与 `blueprint/cleanup/all`（仅 `team=blueprint`）中清理；档案 marker（`@e[tag=blueprint.archive]`）在整场清理时删除；无生物计分板项。

- 档案 marker 在 `wave/prepare_player` 分配到建造台时即建立（带 `blueprint.pending`，`active=1`），用于在准备/过渡/波次阶段识别离场/掉线玩家的建造台槽位；波次正式开始 `wave/start_player` 调 `archive/activate` 时移除 `blueprint.pending`。
- 离场/掉线自修复：每 tick（准备/过渡由 `tick/reconcile`，波次由 `tick/play`）以 `tick/marker_online` 核对 `active=1` 档案与 `@a[team=blueprint,scores={blueprint.slot=0..15}]`：对应玩家不在波次时停用档案、清空其建造台（成绩保留）；`tick/prune` 对残留槽位但档案已停用的重连玩家移出波次并转旁观。等待队列按 `blueprint.q` 连续号出队，缺失/离场/掉线的队列成员在 `queue/pop` 中直接跳过，不占名额也不阻塞后续波次。
- 玩家中途返回大厅时，`player:cleartags` 会清理本模块的玩家计分项；不调用任何游戏流程函数。

## 六、配置键（共享计分板 `board`，`blueprint/setup` 只补默认值）

| 键 | 默认值 | 说明 |
|---|---|---|
| `blueprint.limit` | `120` | 每波秒数（正整数；告示牌循环 30/60/90/120/180/240/300/360/420，或 `blueprint/set_time` 直接设置） |
| `blueprint.cfg.prep_ticks` | `100` | 第一波准备倒计时（tick） |
| `blueprint.cfg.transition_ticks` | `100` | 波次间过渡（tick） |
| `blueprint.cfg.over_ticks` | `100` | 预留结算展示时长配置（实际调度 5s） |
| `blueprint.cfg.max_players` | `16` | 单场同时上场人数上限（对应 16 台） |

运行时键：`blueprint.state`（`state` 计分板）、`blueprint.wave`、`blueprint.phase`、`blueprint.time`、`blueprint.elapsed`、`blueprint.alloc`、`blueprint.qhead`、`blueprint.qtail`、`blueprint.assign.slot`、`blueprint.pcount`、`blueprint.find.ok`、`blueprint.queue.ok` 等，整场清理时由 `blueprint/reset_board` 归零（保留 `limit`、`cfg.*` 与样板清单）。

## 七、队伍与清理

- 预建队伍：`blueprint`（不创建/删除队伍）。首次使用前由管理员执行一次：
  ```mcfunction
  /function dev/temp/blueprint_team
  ```
- 队伍属性：`friendlyFire false`、`collisionRule never`、颜色 `aqua`、前缀 `[G] 蓝图筑造 | `。
- `player:cleartags` 仅清理本模块的玩家标签与计分项（fallback）：不调用游戏流程函数，也不清理 `blueprint_block` 物品（返回大厅时由大厅 `clear` 兜底）；离场/掉线后的档案停用、建造台清空与队列排除由游戏自身 tick 逻辑完成。
- 整场清理 `cleanup/all`：删除档案 marker、清理掉落物与材料、仅重置 `team=blueprint` 玩家的标签/计分项与材料（不触碰已离队/被跳过的玩家）、重置共享板运行时值。

## 八、调试入口

| 命令 | 作用 |
|---|---|
| `blueprint/debug/status` | 查看 state/wave/limit/time/phase/队列指针/样板数 + 全部档案 marker 与队伍玩家状态 |
| `blueprint/debug/force_complete` | 执行者为当前波次上场玩家时，强制完成其当前样板（走 `complete` 正常计分换图） |
| `blueprint/debug/force_complete_all` | 强制全部当前波次上场玩家完成各自样板 |
| `blueprint/debug/skip_sample` | 执行者为上场玩家时，清空其建筑区与参考区并随机更换样板（不计完成数） |
| `blueprint/debug/set_time {seconds:N}` | 设置每波秒数（正整数，校验失败恢复 120） |
| `blueprint/debug/force_wave_end` | 仅 state=3：强制结束当前波次进入 5 秒过渡 |
| `blueprint/debug/force_over` | 仅 state=1..99：强制进入最终结算 |
| `blueprint/debug/reset_self` | 执行者为上场玩家时，重置其建造台（同时清空建筑区与参考区并重新加载样板） |
| `blueprint/debug/reset_all` | 清空全部 16 台建筑区与参考区，并为当前波次玩家重新加载样板 |
| `blueprint/set_time {seconds:N}` | 管理员直接设置每波秒数（正整数） |

## 九、告示牌命令

- 开始告示牌：`/function blueprint/trystart`
- 时间设置告示牌：`/function blueprint/sign/time`（以 `~ ~ ~` 就地刷新告示牌 `front_text.messages[1]`；仅管理员可设置，且仅游戏空闲 state=0 时可设置）
