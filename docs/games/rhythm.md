# 节奏回响（rhythm）玩法

> 数据与音符映射见 [`docs/data/rhythm.md`](../data/rhythm.md)。

## 简介

- **人数**：1 人起任意人数同场，不需要工位与波次，所有人同时观看同一段回响序列并各自复现。
- **目标**：通过听音看粒子记住 8 个音符方块依次奏出的回响序列，再用快捷栏 1-8 的音符物品按 Q 丢弃、按顺序复现；序列从 2 音开始每轮加长 1 音，上限 10 音；每人 1 条命，答错音符或超时淘汰；成功复现 10 音者按复现用时排名，其余按到达轮次排名。
- **分类**：快捷开始「单多人休闲类游戏」；已登记小游戏派对随机池。
- **预建队伍**：`rhythm`（仅表示游戏成员；不创建/删除队伍）。首次使用前由管理员执行一次：
  ```
  /function dev/temp/rhythm_team
  ```
  该函数会创建并配置队伍 `rhythm`：`friendlyFire false`、`collisionRule never`、颜色 `gold`、前缀 `[G] 节奏回响 | `。

## 进入与开始

- 加入：`/function rhythm/join`（或从快捷开始「单多人休闲类游戏」/小游戏派对进入）。
  - 加入不限制组队队长：任何玩家均可直接加入（沿用 golf 等 1 人起游戏惯例），无需队长或组队。
- 加入后出生在 overworld 等候大厅 `(-452, -45, 332)`，面向 `(0, 0)`。
- 开始告示牌点击命令：`/function rhythm/trystart`。
  - 至少 1 名冒险模式玩家可开始，并受现有“仅管理员可开始”校验。
- 点击开始后所有上场玩家立即传送到游玩位置 `(-452, -60, 340)`，面向 `(0, 0)`（面向音符方块），随后进行 5 秒准备倒计时（`rhythm.cfg.prepare`，默认 100 tick）后开始第 1 轮。
- 对局进行中加入的玩家自动进入旁观模式并传送到同一位置观看，下一场可参加；旁观者可用 `/trigger hub` 返回大厅。
- 非战斗玩法：对局成员持续获得抗性提升保护；场上的冒险模式玩家每秒刷新 2 秒隐身效果（隐藏粒子），避免其他玩家干扰；玩家保持冒险模式，只需站位与按 Q 丢弃物品。

## 音符方块与音符物品

- 场地上有 8 个音符方块（音符盒），编号 1-8、固定颜色与音高（1 红 / 2 橙 / 3 黄 / 4 黄绿 / 5 青 / 6 蓝 / 7 紫 / 8 品红，对应同名混凝土标识）；坐标与音高详见 [`docs/data/rhythm.md`](../data/rhythm.md)。
- 播放某个音符时，在对应音符盒**上方一格（y=-58）**以 **force 模式**生成 `minecraft:note` 粒子并播放对应音高音符盒音效；**不使用红石或方块灯亮**表现音符。
- 每名玩家快捷栏 1-8 格（`hotbar.0..7`）固定放置 8 件音符物品：对应颜色混凝土 + `item_name="音符 N"` + `custom_data={rhythm_note:N}`。
- 按 Q 丢弃对应编号物品即视为弹奏该音符；系统识别后立即回收掉落物并补发，保证 8 件物品始终可用（正常布局不会重复发放）。丢弃非音符物品不作输入并被场地清理。

## 播放与复现流程

1. 第 1 轮序列长度 = `rhythm.cfg.min_len`（默认 2）；每轮成功后长度 +1，上限 `rhythm.cfg.max_len`（默认 10）。
2. 每轮序列来源：**50% 概率为预制旋律**（从旋律池随机选一条 8 音模板，按当前长度循环补齐：≤8 取前 N 音、9-10 循环前 1-2 音），**50% 概率为纯随机**（每个音符独立从 1-8 均匀随机，允许重复，如 3-3-7）；每轮重新生成并共享给所有存活玩家。旋律池共 65 条，含常见曲调与东方 Project 曲调（见 [`docs/data/rhythm.md`](../data/rhythm.md) 第十节），可在 `rhythm/setup` 的 `storage rhythm:config melodies` 中增删。
3. 每轮开始时显示“第 N 轮”标题，额外等待 `rhythm.cfg.title_wait`（默认 40 tick = 2 秒）后清除标题并开始播放第一音；各阶段开始时也会清除残留标题，避免遮挡视野。
4. 播放阶段（state 3）：播放间隔随序列长度变慢，`rhythm.beat = rhythm.cfg.beat + max(0, 序列长度 - rhythm.cfg.min_len) × rhythm.cfg.beat_step`（默认基础 15 tick = 0.75 秒/音，每多 1 音加 2 tick = 0.1 秒；2 音 0.75 秒/音，10 音 1.55 秒/音）逐音播放粒子与音效；播放完进入约 1 秒准备（state 4，`rhythm.cfg.prep` 默认 20 tick）。
5. 复现阶段（state 5）：限时 = `max(rhythm.cfg.min_input, 序列长度 × rhythm.cfg.input_per_note)`，默认 `max(5 秒, 长度 × 2.0 秒)`。
6. 播放/准备阶段丢弃音符物品**不判定**，只回收并补发；只有复现阶段丢弃才判定。
7. 复现阶段丢弃的编号等于当前待输入音符（`rhythm.expect`）则进度 +1，全部输入完成则本轮通过；丢弃错误编号立即淘汰。复现阶段每次丢弃（无论正确或错误）都会在该音符对应方块上方播放音符粒子并播放对应音高音效——粒子与音效**仅丢弃者自己可见/可听**。
8. 复现阶段超时：只淘汰尚未完成本轮复现的存活玩家；已完成本轮的存活玩家保留并进入下一轮（达到最大长度时已通关者按通关逻辑处理）。

## 淘汰、通关与排名

- 每人 1 条命；答错或超时立即被淘汰，转为旁观模式并移到 `(-452, -60, 340)`，保留本场到达轮次记录。
- 成功复现 10 音立即通关：记录通关用时（从本轮复现阶段开始到输入最后一位音符的 tick 数），转为旁观；本场立即进入最终结算。
- 最终排名规则：
  - 通关者排在未通关者之前；通关者按通关用时升序，用时相同并列；
  - 未通关者按到达轮次 `rhythm.reached` 降序，同轮并列；
  - 使用竞争排名（1, 2, 2, 4）。
- 结算展示：前 5 名（并列一并展示），包含名次、玩家名、到达轮次、是否通关、通关用时，以及每位在线参与者自己的名次/成绩；约 5 秒后所有玩家返回等候大厅（派对模式进入下一局）。
- 单人也可持续挑战直到失败或通关 10 音；最后一名存活者仍继续逐轮挑战。

## 离场与清理

- **不监听玩家退出**：`player:cleartags` 不包含任何节奏回响逻辑；玩家中途离场/掉线时不做额外清理。其到达轮次/通关状态/用时已在每轮开始、淘汰与通关时同步到玩家档案，仍参与最终排名。
- **仅监听存活**：对局进行中只监听当前是否有存活玩家（`team=rhythm` 且 `tag=rhythm.alive`）；有存活才继续游戏，全部淘汰/离场/掉线导致无存活时立即结束整场进入结算。
- **整场结束自动清理**：`rhythm/over/over` 与 `rhythm/over/tp` 会统一清理全部在线玩家的 `rhythm.*` 标签、计分项、8 种音符物品与掉落物，并清空玩家档案、序列与临时数据（含预览调度），恢复等候区状态后可再次点击告示牌开始新一场。

## 调试入口

调试命令位于 `minecraft:rhythm/debug/*`，均带中文提示与状态校验（状态不符时提示且不执行错误操作）：

| 命令 | 状态要求 | 作用 |
|---|---|---|
| `/function minecraft:rhythm/debug/status` | 任意时刻（建议对局中） | 查看 state/轮次/长度/播放指针/倒计时/存活人数/当前序列/各玩家进度等状态 |
| `/function minecraft:rhythm/debug/preview_melody {index:0}` | 任意时刻 | 预览旋律池中下标 `index`（从 0 开始，按旋律表顺序）的 8 音模板：按 0.75 秒/音在对应音符方块上方播放音符粒子与音效（全服可见/可听），并在聊天栏显示曲名与音符序列 |
| `/function minecraft:rhythm/debug/force_seq {seq:[3,3,7],len:3}` | state 2..6 且存在存活玩家 | 设置当前序列并立即从头播放；严格校验 `len` 为 `1..rhythm.cfg.max_len` 的整数（小数/非数字拒绝）、`seq` 长度等于 `len`、每个音符为 1..8 的整数。兼容写法：`{seq:"[3,3,7]",len:3}` |
| `/function minecraft:rhythm/debug/set_len {len:5}` | state 2..6 且存在存活玩家 | 严格校验 `len` 为 `1..rhythm.cfg.max_len` 的整数（小数/非数字拒绝），校验通过后按新长度重新生成序列并从头播放 |
| `/function minecraft:rhythm/debug/skip_play` | state 3 或 4 | 跳过播放/准备直接进入复现输入阶段（复用 `rhythm/input/start`） |
| `/function minecraft:rhythm/debug/force_out {player:"<玩家名>"}` | state 2..6 | 强制淘汰指定存活玩家（复用 `rhythm/eliminate`） |
| `/function minecraft:rhythm/debug/reset_input` | state 5 | 所有存活玩家 `progress=0`、刷新 `expect=seq[0]`、重置复现倒计时为 `rhythm.limit`、清理掉落物并恢复 8 件音符物品 |
| `/function minecraft:rhythm/debug/force_settle` | state 1..99 | 立即调用 `rhythm/over/over` 进入结算 |

- `force_seq` / `force_out` / `set_len` 是宏函数，调用时必须带参数（内联 `{...}` 或 `with storage`）；`force_seq` / `set_len` 校验失败会清理调试临时数据并返回，不会改变当前序列/长度或提示成功；详细参数与兼容说明见 [`docs/data/rhythm.md`](../data/rhythm.md) 第八节。

## 交付提醒

- 开始告示牌点击命令：`/function rhythm/trystart`（管理员需先用 `/function dev/temp/rhythm_team` 创建队伍一次，并在大厅开启允许管理员开始或使用现有管理员开始模式）。
- 管理/验收建议流程：
  1. 执行 `/function dev/temp/rhythm_team` 创建队伍；
  2. `/function rhythm/join` 进入等候区，点击告示牌开始（或直接 `/function rhythm/trystart`）；
  3. 准备倒计时时可用 `/function minecraft:rhythm/debug/force_seq {seq:[1,2,3],len:3}` 指定序列验收；播放中可用 `skip_play` 直接进入复现阶段；
  4. 复现阶段可验证错音淘汰（`force_out`）、超时（等待倒计时耗尽）、通关（`set_len {len:10}` 后复现或用 `force_seq`）、结算（`force_settle`）与中途离场保留；
  5. 每轮/整场结束后检查掉落物、物品、标签与计分无残留。
- 场地与 8 个音符方块需按 [`docs/data/rhythm.md`](../data/rhythm.md) 由用户预先搭建；所有对局参数可通过 `board` 上的 `rhythm.cfg.*` 计分项调整。
