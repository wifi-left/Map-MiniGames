# 节奏回响（rhythm）数据

> 正确性与免责声明：[docs/DISCLAIMER.md](../DISCLAIMER.md)

> 数据文件：`docs/data/rhythm.md`（对应玩法文档：`docs/games/rhythm.md`）
> 更新时间：2026-12-18

## 一、场地坐标（overworld）

| 项目 | 坐标 / 值 |
|---|---|
| 等候大厅出生点 | `/tp @s -452 -45 332 0 0` |
| 进入游戏 / 旁观位置 | `/tp @s -452 -60 340 0 0`（旁观者 `spectator` 同位置） |
| 开始告示牌 | 用户已手动摆放，不固定坐标；点击执行 `function rhythm/trystart` |

## 二、音符方块（8 个，note_block + 颜色混凝土标识 + 数字 1-8）

| 编号 | 坐标 (x, y, z) | 混凝土颜色 / ID | 使用次数（`note` 值） | 音名 | `/playsound` 音高 | Java 音符粒子颜色（参考） |
|---|---|---|---|---|---|---|
| 1 | (-448, -59, 345) | 红 `red_concrete` | 0 | F♯3 | 0.5 | `#77D700` |
| 2 | (-449, -59, 345) | 橙 `orange_concrete` | 2 | G♯3 | 2^(-10/12) ≈ 0.561231 | `#B2A500` |
| 3 | (-450, -59, 345) | 黄 `yellow_concrete` | 4 | A♯3 | 2^(-8/12) ≈ 0.629961 | `#E26500` |
| 4 | (-451, -59, 345) | 黄绿 `lime_concrete` | 5 | B3 | 2^(-7/12) ≈ 0.667420 | `#F34100` |
| 5 | (-453, -59, 345) | 青 `cyan_concrete` | 7 | C♯4 | 2^(-5/12) ≈ 0.749154 | `#FE000F` |
| 6 | (-454, -59, 345) | 蓝 `blue_concrete` | 9 | D♯4 | 2^(-3/12) ≈ 0.840896 | `#E8005A` |
| 7 | (-455, -59, 345) | 紫 `purple_concrete` | 11 | F4 | 2^(-1/12) ≈ 0.943874 | `#AE00A9` |
| 8 | (-456, -59, 345) | 品红 `magenta_concrete` | 12 | F♯4 | 1.0 | `#8600CC` |

说明：
- 音高参考 Minecraft Wiki「音符盒」：标准音域 F♯3~F♯5，使用次数/`note` 值 0~24（第一八度 0~12、第二八度 12~24；`/playsound` 音高 0.5~2.0）。
- 音符盒上方一格必须为空气（原版发声条件）；播放时在对应音符盒上方一格（y+1）以 **force 模式**生成 `minecraft:note` 音符粒子并播放对应音高音效；不做方块灯亮。
- 上方一格粒子落点坐标：`(x, -58, z)`（即音符盒 y=-59 的 +1 格）；粒子 force、音符音效与音高按上表。

## 三、音符物品（快捷栏 1-8 格）

| 编号 | 物品 | `item_name` | 自定义数据编号 |
|---|---|---|---|
| 1 | `minecraft:red_concrete` | 音符 1 | `rhythm_note:1` |
| 2 | `minecraft:orange_concrete` | 音符 2 | `rhythm_note:2` |
| 3 | `minecraft:yellow_concrete` | 音符 3 | `rhythm_note:3` |
| 4 | `minecraft:lime_concrete` | 音符 4 | `rhythm_note:4` |
| 5 | `minecraft:cyan_concrete` | 音符 5 | `rhythm_note:5` |
| 6 | `minecraft:blue_concrete` | 音符 6 | `rhythm_note:6` |
| 7 | `minecraft:purple_concrete` | 音符 7 | `rhythm_note:7` |
| 8 | `minecraft:magenta_concrete` | 音符 8 | `rhythm_note:8` |

- 玩家按 Q 丢弃对应编号物品即视为弹奏该音符；系统识别后立即回收掉落物并补发，保证 8 件始终可用。
- 播放/准备阶段丢弃不判定并回收；复现阶段才判定；非音符物品忽略并清理。

## 四、对局参数

| 项目 | 默认值 | 可配置 |
|---|---|---|
| 序列起始长度 | 2 音 | 是 |
| 序列最大长度 | 10 音 | 是 |
| 每轮增长 | +1 音 | 是 |
| 音符生成规则 | **每轮 50% 概率从预制旋律池随机选一条 8 音模板（按当前长度循环补齐）；另 50% 纯随机：每个音符独立从 1-8 均匀随机（允许重复，如 3-3-7）。每轮重新生成并共享给所有存活玩家** | 旋律池可配置 |
| 播放间隔 | **随序列长度变慢**：基础 0.75 秒/音 + 每超出起始长度 1 音加 0.1 秒（2 tick）；2 音 0.75 秒/音、10 音 1.55 秒/音 | 是 |
| 播放后准备 | 约 1 秒 | 是 |
| 复现限时 | `max(5 秒, 序列长度 × 2.0 秒)` | 是 |
| 生命 | 每人 1 条命；错音或超时直接淘汰 | 是 |
| 通关 | 成功复现 10 音即通关，按复现用时排名；其余按到达轮次排名；全员同轮失败并列 | — |

## 五、流程规则摘要

1. 1 人起任意人数同场，5 秒准备后开始第 1 轮（长度 2）。
2. 每轮依次：第 N 轮标题（额外等待 `rhythm.cfg.title_wait`，默认 2 秒）→ 播放阶段（50% 预制旋律 / 50% 纯随机，按动态间隔逐音粒子 + 音效，首音播放前清除标题）→ 约 1 秒准备 → 复现阶段（限时，玩家每次复弹播放仅自己可见的音符粒子与仅自己可听的音效）→ 本轮判定。
3. 复现阶段按正确顺序丢弃 1-8 音符物品；错音或超时立即淘汰并转旁观。
4. 所有存活通过则序列 +1 进入下一轮；到 10 音全部复现成功即通关结算。
5. 全员同轮失败按此前到达轮次排名（同轮并列）；中途离场保留到达轮次；整场结束前 5 名与自己的成绩。
6. 对局中每秒给场上冒险模式玩家刷新 2 秒隐身效果（隐藏粒子），避免其他人干扰；旁观者与等待区不生效。

## 六、状态机与配置键

| `rhythm.state state` | 含义 |
|---|---|
| `0` | 空闲 / 等候区（等待大厅 `(-452, -45, 332)`） |
| `1` | 开局清理过渡（短暂；`forceload` 加载游戏区，tick 等待区块就绪后再初始化档案与准备倒计时） |
| `2` | 开局 5 秒准备倒计时（`rhythm.cfg.prepare` tick） |
| `3` | 播放回响序列（每 `rhythm.beat` tick 播放 1 音；`rhythm.beat = beat + max(0, len-min_len) × beat_step`，先等待 `title_wait` 后首音） |
| `4` | 播放后准备（`rhythm.cfg.prep` tick，不判定丢弃） |
| `5` | 复现输入阶段（限时 `rhythm.limit`，判定丢弃） |
| `6` | 本轮结束展示（`rhythm.cfg.result_hold` tick，随后下一轮或结算） |
| `100` | 最终结算展示（展示 `rhythm.cfg.over_hold` 约 5 秒后 `over/tp` 回大厅/派对下一局） |

配置值存于 `board` 计分项（`rhythm/setup` 仅在缺失时补默认，`/reload` 不覆盖手改；另用 `rhythm.cfg.ver` 做默认值版本迁移，当前版本 3：旧世界自动将复现限时 60/24 迁移为 100/40、播放间隔 10 迁移为 15）：

| 计分项 | 默认 | 说明 |
|---|---|---|
| `rhythm.cfg.min_len` | 2 | 序列起始长度 |
| `rhythm.cfg.max_len` | 10 | 序列最大长度 |
| `rhythm.cfg.beat` | 15 | 每音基础播放间隔（tick，0.75 秒） |
| `rhythm.cfg.beat_step` | 2 | 序列每超出起始长度 1 音，每音间隔额外增加的 tick（0.1 秒/音） |
| `rhythm.cfg.title_wait` | 40 | 第 N 轮标题显示后额外等待的 tick（2 秒），随后清除标题并播放首音 |
| `rhythm.cfg.prep` | 20 | 播放后准备（tick，1 秒） |
| `rhythm.cfg.prepare` | 100 | 开局准备倒计时（tick，5 秒） |
| `rhythm.cfg.min_input` | 100 | 复现最低限时（tick，5 秒） |
| `rhythm.cfg.input_per_note` | 40 | 每音增加限时（tick，2 秒/音） |
| `rhythm.cfg.result_hold` | 40 | 本轮结果展示（tick，2 秒） |
| `rhythm.cfg.over_hold` | 100 | 最终结算展示（约 5 秒） |
| `rhythm.limit` | 运行时计算 | 本轮复现限时 = `max(min_input, len * input_per_note)` |

- 音符方块配置存于 `storage rhythm:config notes`（8 条，下标 0..7 对应编号 1..8，字段 `id/x/y/z/note/pitch/sound/color`，其中 `y=-58` 为音符盒上方一格）。
- 预制旋律池存于 `storage rhythm:config melodies`（共 65 条；数组，每条 `{name:"曲名",notes:[8 个 1..8 整数]}`），由 `rhythm/setup` 每次重载重建，可直接增删条目；每轮 50% 概率随机选一条，8 音模板按当前长度循环补齐（如长度 10 时为前 8 音 + 前 2 音）。
- 当前对局数据存于 `storage rhythm:state`（`seq` 当前序列、`players` 玩家档案数组）；临时数据存于 `storage rhythm:temp`，由 `rhythm/clean_temp` 清理。
- 参与者定位：以 `team=rhythm` 且 `scores={rhythm.idx=0..}`（state 2 起由档案下标标记）判定本场参与者，不再使用 `rhythm.play` 标签；玩家标签：`rhythm.alive`（存活答题中）、`rhythm.out`（已淘汰）、`rhythm.finished`（已通关 10 音）、`rhythm.passed`（本轮已通过）、`rhythm.failed`（本轮新淘汰，仅用于本轮结果播报，每轮开始清理）、`rhythm.ordered`/`rhythm.ranked`/`rhythm.rank.new`（初始化与排名临时标签）。
- 玩家计分项：`rhythm.reached`（到达轮次）、`rhythm.progress`（本轮正确输入数）、`rhythm.expect`（当前待输入音符 1..8）、`rhythm.finish`（通关用时 tick）、`rhythm.rank`（最终名次）、`rhythm.idx`（档案下标）。

## 七、最终命令表

| 命令 | 作用 |
|---|---|
| `/function rhythm/join` | 加入《节奏回响》等候区（也用于快捷开始/派对入口；本命令等价 `minecraft:rhythm/join`） |
| `/function rhythm/trystart` | 开始告示牌点击命令：至少 1 名冒险模式玩家 + 管理员可开始校验，通过后调用 `rhythm/start` |
| `/function dev/temp/rhythm_team` | **首次使用前由管理员执行一次**：创建并配置预建 MC 队伍 `rhythm`（`friendlyFire false`、`collisionRule never`、`color gold`、前缀 `[G] 节奏回响` 加竖线分隔符）；游戏函数不会 `team add/remove` |
| `/function rhythm/start` | 内部开局初始化（参与者保持冒险模式等待加载，`resetover` 按队伍+冒险模式识别并分配 `rhythm.idx`、清理并进入 5 秒准备倒计时） |
| `/function rhythm/tick` | 每 tick 逻辑（由 `map_main/main.mcfunction` 在 `rhythm.state` 为 `1..` 时调用） |
| `/function rhythm/second` | 每秒逻辑/HUD（由 `map_main/second.mcfunction` 在 `rhythm.state` 为 `1..` 时调用） |
| `/function rhythm/reset` / `rhythm/resetover` / `rhythm/abort` | 开局清理、放置玩家/建档、人数不足取消 |
| `/function rhythm/over/over` / `rhythm/over/tp` | 最终结算展示与 5 秒后回大厅/派对下一局 |
| `/function rhythm/spec` | 对局进行中加入者转旁观 |
| `/function rhythm/item/give` / `rhythm/input/start` / `rhythm/round/start` 等 | 内部子函数（音符物品发放、复现初始化、轮次开始等，一般无需手动调用） |

## 八、调试入口（`minecraft:rhythm/debug/*`）

所有调试入口均带中文提示，并在状态不符时友好提示且不执行错误操作；宏入口需按示例带参调用。

| 命令 | 状态要求 | 作用 |
|---|---|---|
| `/function minecraft:rhythm/debug/status` | 任意时刻（建议对局中） | 输出 `state`、轮次 `round_no`、序列长度 `len`、播放指针 `playidx`、阶段倒计时 `phase`、本轮限时 `limit`、存活人数、参与者人数、`next`、旋律模式、当前序列 `seq`，以及每名参与者的 `reached/progress/expect/idx` 与标签 |
| `/function minecraft:rhythm/debug/preview_melody {index:0}` | 任意时刻 | 预览旋律池中下标 `index`（从 0 开始，对应第十节旋律表顺序）的 8 音模板：复制模板后按 0.75 秒/音（15 tick）在对应音符方块上方生成 `minecraft:note` 粒子并播放对应音高音效（对全服可见/可听）；聊天栏输出曲名与音符序列；`index` 越界提示且不播放；新预览会取消前一次未播完的预览 |
| `/function minecraft:rhythm/debug/force_seq {seq:[3,3,7],len:3}` | `state` 2..6 且存在存活玩家 | 严格校验 `len` 为 `1..rhythm.cfg.max_len` 的整数（小数/字符串/复合等非整数拒绝）、`seq` 长度等于 `len`、每个音符为 `1..8` 的整数后写入当前序列并立即从头播放（`len` 与 `seq` 一致）；校验失败清理临时数据并返回，不改变当前序列。兼容写法：`{seq:"[3,3,7]",len:3}`（`seq` 以 SNBT 字符串传入，宏替换后仍是合法列表） |
| `/function minecraft:rhythm/debug/set_len {len:5}` | `state` 2..6 且存在存活玩家 | 严格校验 `len` 为 `1..rhythm.cfg.max_len` 的整数（小数/非数字拒绝），校验失败清理临时数据并返回；通过后按新长度重新随机生成序列并从头播放 |
| `/function minecraft:rhythm/debug/skip_play` | `state` 3 或 4 | 跳过播放/准备，直接调用 `rhythm/input/start` 进入复现输入阶段（若已在 state 5 会提示改用 `reset_input`） |
| `/function minecraft:rhythm/debug/force_out {player:"<玩家名>"}` | `state` 2..6 | 强制淘汰指定存活玩家（校验其存在且带 `rhythm.alive`，复用 `rhythm/eliminate`） |
| `/function minecraft:rhythm/debug/reset_input` | `state` 5 | 清除所有存活玩家 `rhythm.passed`、`progress=0`、刷新 `expect=seq[0]`、重置复现倒计时为 `rhythm.limit`、清理掉落物并恢复 8 件音符物品 |
| `/function minecraft:rhythm/debug/force_settle` | `state` 1..99 | 立即调用 `rhythm/over/over` 进入最终结算（state 100 提示已在结算，state 0 提示未开局） |

说明：
- `force_seq` / `force_out` / `set_len` 为宏函数（文件内含 `$` 宏行），调用时必须带参数（内联 `{...}` 或 `with storage`）；`force_seq` 先写入 `storage rhythm:temp dbg_force` 校验，再由 `rhythm/debug/force_seq_apply` 写入 `rhythm:state seq` 与 `rhythm.len`。
- 调试辅助函数：`rhythm/debug/play_now`（重置输入/物品并从头播放当前序列，供 `force_seq`/`set_len` 复用）、`rhythm/debug/seq_check_loop` / `seq_check_i`（逐音校验，每轮重置临时分并复制元素做严格整数类型校验）、`rhythm/debug/verify_len` / `verify_note`（宏，校验整数类型且等于规范化值）、`rhythm/debug/clean_dbg`（清理 `dbg_force/dbg_seq_idx/dbg_elem/dbg_norm`，所有失败分支与成功结束均调用）。`rhythm.dbg.*` 使用 `board` 计分项，已在 `rhythm/reset_board` 中清零；调试临时键均纳入 `rhythm/clean_temp`。

## 九、清理说明

- **每轮**：`rhythm/round/start` 清除 `rhythm.passed`、重置存活玩家 `progress/expect` 并补发 8 件音符物品；状态 2..6 每 tick 由 `rhythm/input/process` 执行 `input/detect`（缺失音符识别）→ `item/kill_drops`（清理音符掉落与场地掉落物）→ `item/ensure`（精确补发快捷栏 0..7 物品）。淘汰/通关立即清空该玩家音符物品并转旁观；本轮结果展示后保留存活玩家与物品进入下一轮。
- **整场结算**：`rhythm/over/over` 清除 `rhythm.alive/passed` 等临时标签、清理掉落物与全队音符物品并调用 `rhythm/item/clear_all` 清理全部玩家的 8 种 `rhythm_note` 物品、同步在线参与者档案、计算竞争排名并展示前 5 名（并列一并展示）与个人成绩；5 秒后 `rhythm/over/tp` 再次调用 `rhythm/item/clear_all`，触发派对下一局（如有 `play.total`）、其余成员 `rhythm/join` 回等候厅，并移除全部 `rhythm.*` 玩家标签、重置全部玩家 `rhythm.*` 计分项，清空 `storage rhythm:state players/seq` 与 `storage rhythm:temp`，调用 `rhythm/reset_board` 重置共享板值（保留 `rhythm.cfg.*` 配置）。
- **玩家离场/掉线（不监听退出）**：`player:cleartags` 不包含任何 rhythm 逻辑，也不保留离场监听入口；玩家中途离场/掉线时不做额外清理。其档案在每轮开始、淘汰与通关时已同步 `reached/finished/time`，仍参与最终排名；整场结束时由 `rhythm/over/over` 与 `rhythm/over/tp` 统一自动清理全部在线玩家的 rhythm 标签、计分项、音符物品与掉落物，以及档案、序列与临时数据。
- **仅监听存活**：对局中 `rhythm/tick` 只监听存活玩家（`team=rhythm` 且 `tag=rhythm.alive`）；有存活继续游戏，无存活（全员淘汰/离场/掉线/被移出队伍）立即结束整场进入结算；不再监听 `rhythm.play` 参与者标签。
- **重载**：`rhythm/setup` 只补配置默认值，不 `remove`/重建计分项；`map_main/setup` 只 `scoreboard objectives add` 不 `remove rhythm.*`，保留进行中对局数据。
- **队伍**：预建队伍 `rhythm` 只由管理员执行 `dev/temp/rhythm_team` 手动创建/配置；所有 rhythm 游戏函数与 `setup` 均不执行 `team add`/`team remove`，只 `team join rhythm` 与 `team modify rhythm ...` 属性。

## 十、预制旋律池

音符编号 `1..8` 对应音阶 do/re/mi/fa/sol/la/ti/高音 do（F# 大调音阶，映射到上表 1-8 号方块）。

| 曲名 | 8 音模板（编号 1..8） |
|---|---|
| 小星星 | `1 1 5 5 6 6 5 4` |
| 两只老虎 | `1 2 3 1 1 2 3 1` |
| 欢乐颂 | `3 3 4 5 5 4 3 2` |
| 生日快乐 | `5 5 6 5 8 7 5 5` |
| 铃儿响叮当 | `3 3 3 3 3 3 5 1` |
| 茉莉花 | `3 5 6 1 1 6 5 6` |
| U.N.オーエンは彼女なのか？ | `5 5 4 5 8 7 5 4` |
| 亡き王女の為のセプテット | `5 5 4 5 6 5 4 3` |
| Bad Apple!! | `5 5 6 5 4 5 3 5` |
| 少女綺想曲 ～ Dream Battle | `1 3 4 5 7 5 4 3` |
| おてんば恋娘 | `1 1 2 3 2 1 7 1` |
| 恋色マスタースパーク | `1 3 5 6 8 6 5 3` |
| ネクロファンタジア | `6 7 8 7 6 5 4 5` |
| 新年好 | `1 1 1 5 3 3 3 1` |
| 小蜜蜂 | `5 3 3 4 2 2 1 1` |
| 划小船 | `1 1 1 2 3 3 2 3` |
| 玛丽有只小羊羔 | `3 2 1 2 3 3 3 2` |
| 伦敦桥 | `5 6 5 4 3 3 4 5` |
| 摇篮曲 | `3 3 5 3 3 5 3 1` |
| 平安夜 | `5 6 5 3 2 3 5 6` |
| 卡农 | `1 5 6 4 3 2 1 5` |
| 致爱丽丝 | `3 2 3 2 3 7 5 4` |
| 土耳其进行曲 | `1 2 3 1 5 4 3 1` |
| 天鹅湖 | `6 8 7 6 5 4 3 4` |
| 千与千寻 | `1 2 3 5 3 2 1 7` |
| 天空之城 | `6 7 8 6 5 6 7 5` |
| 菊次郎的夏天 | `5 3 4 5 5 3 4 5` |
| 龙猫 | `2 3 5 3 2 1 2 3` |
| 哆啦A梦 | `5 5 3 5 6 5 3 2` |
| 蜡笔小新 | `1 3 5 1 5 3 2 1` |
| 西游记 | `5 5 6 5 3 1 2 3` |
| 葫芦娃 | `1 3 5 5 3 1 5 6` |
| 丢手绢 | `5 5 3 3 2 2 1 2` |
| 小螺号 | `1 3 5 3 2 1 2 3` |
| 卖报歌 | `5 3 5 3 5 5 6 5` |
| 让我们荡起双桨 | `5 3 2 1 2 3 5 3` |
| 小兔子乖乖 | `5 3 5 3 2 2 1 1` |
| 拔萝卜 | `5 5 6 5 5 3 2 1` |
| 读书郎 | `5 3 5 3 5 6 5 3` |
| 友谊地久天长 | `5 1 3 2 1 3 5 6` |
| 雪绒花 | `3 5 8 6 5 3 2 3` |
| 红河谷 | `1 2 3 1 1 6 5 1` |
| 竹取飛翔 ～ Lunatic Princess | `1 2 3 5 6 8 6 5` |
| 幽雅に咲かせ、墨染の桜 ～ Border of Life | `6 5 4 3 4 5 6 8` |
| 上海紅茶館 ～ Chinese Tea | `1 2 3 5 3 2 1 6` |
| 月時計 ～ ルナ・ダイアル | `5 4 5 6 8 6 5 4` |
| 彼岸帰航 ～ Riverside View | `6 5 6 8 7 5 3 5` |
| 風神少女 | `1 3 4 5 6 5 4 3` |
| 神々が恋した幻想郷 | `5 6 8 7 6 5 3 2` |
| 神さびた古戦場 ～ Suwa Foughten Field | `3 5 6 8 6 5 3 2` |
| 東方妖々夢 ～ Ancient Temple | `5 6 8 6 5 3 2 3` |
| 広有射怪鳥事 ～ Till When? | `1 3 4 5 6 5 3 2` |
| アルティメットトゥルース | `6 8 7 6 5 6 8 6` |
| 妖々跋扈 | `3 5 6 5 3 2 3 5` |
| 東方緋想天 | `1 3 5 7 8 7 5 3` |
| 有頂天変 ～ Wonderful Heaven | `5 6 8 7 6 8 6 5` |
| 暮色蒼然 | `5 4 3 4 5 6 5 4` |
| 明日ハレの日、ケの昨日 | `3 4 5 6 8 6 5 4` |
| 稲田姫様に叱られるから | `2 3 5 3 2 1 3 2` |
| 信仰は儚き人間の為に | `5 6 8 6 5 3 2 5` |
| 御柱の墓場 ～ Grave of Being | `6 5 4 5 6 8 6 5` |
| 少女が見た日本の原風景 | `1 5 6 8 6 5 3 1` |
| 月まで届け、不死の煙 | `5 6 8 7 6 5 3 5` |
| ほおずきみたいに紅い魂 | `6 5 6 8 7 6 5 3` |
| 魔法少女達の百年祭 | `1 5 6 5 3 5 6 8` |

规则：
- 每轮生成序列前掷 `random value 0..99`，`0..49`（50%）从上述池中均匀随机选一条，其余 50% 保持逐音 1..8 纯随机。
- 选中的旋律为 8 音模板：当前长度 ≤8 取前 N 音；长度 9-10 从头循环补齐（前 8 音 + 前 1/2 音）。
- 旋律池可在 `rhythm/setup.mcfunction` 的 `storage rhythm:config melodies` 中自由增删/改音符，要求每条 `notes` 为 8 个 `1..8` 整数。
