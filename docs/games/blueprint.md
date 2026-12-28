# 蓝图筑造（blueprint）玩法

> 数据与场地图纸见 [`docs/data/blueprint.md`](../data/blueprint.md)。
> 相关 ADR：[0003-single-game-team-with-faction-tags.md](../adr/0003-single-game-team-with-faction-tags.md)、[0004-blueprint-adventure-mode-barrier-stations.md](../adr/0004-blueprint-adventure-mode-barrier-stations.md)。

## 简介

- **人数**：1 人即可开始；单场最多 16 人同时上场，对应 4×4 共 16 个独立建造台；超过 16 人自动分波次轮流上场，未上场者在旁观席等待下一波。
- **目标**：照着参考区的 7×7×7 样板，在自己的 7×7×7 建造区逐格复刻（含空气与方块状态）；每完成一张立即自动换下一张，默认每波 120 秒，按完成数排名，同分比完成最后一张的波次内用时。
- **分类**：快捷开始「单多人休闲类游戏」；已登记小游戏派对随机池。
- **预建队伍**：`blueprint`（仅表示游戏成员；不创建/删除队伍）。首次使用前由管理员执行一次：
  ```mcfunction
  /function dev/temp/blueprint_team
  ```
  该函数会创建并配置队伍 `blueprint`：`friendlyFire false`、`collisionRule never`、颜色 `aqua`、前缀 `[G] 蓝图筑造 | `（`[G]` 代表 Game）。

## 进入与开始

- 加入：`/function blueprint/join`（或从快捷开始「单多人休闲类游戏」/ 小游戏派对进入）。
- 加入后出生在 overworld 等候大厅 `(-503, -45, 288)`，面向 `(0, 0)`，冒险模式。
- 开始告示牌点击命令：`/function blueprint/trystart`。
  - 至少 1 名冒险模式玩家可开始，并受现有“仅管理员可开始”校验。
  - 点击后先强制加载 4×4 建造台区域（`/forceload add -693 301 -562 388`），等待区块就绪；随后分配第一波（最多 16 人）与等待队列，进入 5 秒准备倒计时。
  - 第一波玩家被传送到各自建造台的建造区中心（源模板 `(-535, -52, 309)`，各台按偏移换算为 `(-571-34c, -52, 310+23r)`），面向参考区（-x 方向）；其余等待者进入旁观模式并位于 4×4 矩阵中心 `(-627.5, -30, 344.5)`。
- 波次进行中再加入的玩家：自动排入下一波等待队列并旁观当前波次。
- 准备阶段结束后第一波正式开始；之后每波固定跑满当前设置时长（若该波所有上场玩家都离场/掉线则提前结束）。

## 建造台与样板

- 4×4 阵列（不含原模板区域）每台：
  - 最小角 `(-591-34c, -54, 301+23r)`（c=列 0..3，r=行 0..3）；
  - 建造区 `(-574-34c .. -568-34c, -52..-46, 307+23r .. 313+23r)`；
  - 参考区 `(-585-34c .. -579-34c, -52..-46, 307+23r .. 313+23r)`；
  - 玩家站位中心 `(-571-34c, -52, 310+23r)`。
- 每台为封闭隔间，由屏障/不可破坏方块限制移动，玩家可在自己建造台内自由移动但不能离开隔间、不能破坏围栏/地板/参考区。
- 样板统一 7×7×7 包围盒，未使用位置为空气；样板库由 `storage blueprint:data samples` 清单数据驱动，结构模板位于 `minecraft:blueprint/<id>`（结构文件 `data/minecraft/structure/blueprint/<id>.nbt`）。
- 当前清单（共 19 张）：`cookie`（曲奇）、`small_sandbox`（小沙盒）、`smile`（笑脸）、`watermelon`（西瓜）、`anchor`（锚点）、`character_a`（字母A）、`character_e`（字母E）、`character_g`（字母G）、`character_i`（字母I）、`character_m`（字母M）、`character_m_yellow`（黄色M）、`character_n`（字母N）、`grass_block_flat`（草方块）、`idk_what_1`（未知1）、`melon`（甜瓜）、`plugins`（插件）、`purple_flower`（紫花）、`red_flower`（红花）、`traffic_light`（红绿灯）；每次换图从清单**纯随机**抽取（允许重复）。
- 扩充样板：把新的 7×7×7 结构文件放入 `data/minecraft/structure/blueprint/<id>.nbt`，并在 `blueprint/setup` 的清单追加一条 `{id:"<id>",name:"显示名"}` 即可，无需修改游戏逻辑。
- 加载样板前**必须先 `fill` 清空参考区**（结构模板可能不含空气），再执行 `/place template minecraft:blueprint/<id> <参考区最小角>`；完成换图/波次开始/结束/重置时均同时清空建筑区与参考区。
- 完成判定：每 tick 用 `if blocks ... all` 比较建造区与参考区 7×7×7 逐格完全一致（含空气与方块状态）。

## 材料与操作

- 玩家保持冒险模式，不开放飞行；常驻急迫 IV（`haste` 等级 IV）与跳跃提升 V（每秒刷新 2 秒）；混凝土道具额外带 `mining_efficiency +5` 与 `block_interaction_range +4` 属性修饰符（主手持有生效），并带 `tool` 组件：是挖掘 `#blueprint:building_blocks` 的正确工具（`speed 100.0`、`correct_for_drops false` 破坏不掉落物品、`damage_per_block 0`）；每 tick 仅清理活跃上场玩家（`team=blueprint,gamemode=adventure`）周围 8 格内的掉落物（`tick.mcfunction` 调用 `kill_near`，旁观者不清理；`kill_drops` 仅用于波次/整场清理）。
- 快捷栏前 8 格固定发放 8 种混凝土：`white_concrete`、`black_concrete`、`red_concrete`、`lime_concrete`、`yellow_concrete`、`green_concrete`、`light_blue_concrete`、`purple_concrete`，数量不足自动补满至一组（64）。
- **兼容补充**：现有样板 `cookie` / `small_sandbox` 使用了 `brown_concrete`，为保证现有样板可复刻，快捷栏第 9 格额外发放 `brown_concrete`，并一并纳入 `#blueprint:building_blocks` 标签；如后续更新样板去掉棕色，可移除该补充格。
- 道具带 `can_place_on`（`#blueprint:building_blocks` 与 `#wool`）与 `can_break`（`#blueprint:building_blocks`）白名单；冒险模式下只能放置/破坏建筑方块，参考区与围栏不在可破坏范围。
- 每完成一张：完成数 +1、记录完成时的波次内用时、播放成功反馈（音效+标题），随后同时清空建造区与参考区并随机加载下一张样板。

## 波次、计时、排名与结算

- 默认每波 120 秒；时间设置告示牌点击循环 `30 / 60 / 90 / 120 / 180 / 240 / 300 / 360 / 420` 秒并在 `~ ~ ~` 就地刷新告示牌第二行；仅管理员可设置，且仅在游戏空闲（state=0）时可设置，游戏开始后禁止修改。管理员也可在游戏空闲时直接执行 `/function blueprint/set_time {seconds:60}` 设置任意正整数秒数。
- 每波结束进入 5 秒过渡：展示当前累计排名（前 5 名 + 每位在线玩家自己的名次、完成数、用时）；清空全部 16 台建筑区与参考区；本波玩家转旁观并移到矩阵中心；若等待队列非空，取队首至多 16 人准备下一波并在过渡结束后开始。
- 若等待队列为空：过渡结束后进入最终结算（state=100），展示最终统一排名（前 5 名 + 自己的名次/完成数/用时），5 秒后所有非派对玩家回到等候大厅并恢复冒险模式，可再次点击告示牌开新场（派对模式触发下一局）。
- 排名规则：完成数多者靠前；完成数相同则完成最后一张的波次内用时较短者靠前；仍相同并列（1,2,2,4）。未完成任何样板的玩家用时视为无穷，完成数 0 的玩家并列垫底。
- 每名玩家在同一场会话中只上场一个波次；已上场的玩家在后续波次保持旁观等待最终排名。
- 派对模式下按最终名次发放小游戏积分：第 1~5 名依次 `+5/+4/+3/+2/+1`（并列同名次；仅前 5 名得分）。
- Actionbar：准备/过渡显示倒计时；波次进行中上场玩家显示剩余时间、完成数与当前样板序号；旁观者显示剩余时间。

## 离场与清理

- 中途返回大厅（`/trigger hub`）或掉线的上场玩家：成绩保留在档案 marker 中（每次完成时已同步），其建造台清空并移出当前波次；准备/过渡阶段已分配建造台的玩家同样通过 `pending` 档案 marker 在离场/掉线时清空建造台并移出下一波。排队但尚未上场的玩家离场/掉线时由 `queue/pop` 跳过其队列号，不记成绩且不占后续名额。
- 自修复路径：`blueprint/tick/reconcile`（准备/过渡）与 `blueprint/tick/play`（波次）每 tick 用 `tick/marker_online` 停用不在波次的 active 档案并清理对应建造台、用 `tick/prune` 把已掉线重连但档案已停用的波次玩家移出本波；`player:cleartags` 不调用任何游戏流程函数。
- 所有跨 tick 玩家标签与计分项在 `player:cleartags` 与整场 `cleanup/all` 中统一清理。
- 每波开始/结束、完成换图、离场、调试重置均同时 `fill` 清空「建筑区」与「参考区」，再按需 `/place template`；同时清理站体内走道（排除建造区与参考区）玩家越界放置的混凝土。
- 强制加载范围：`/forceload add -693 301 -562 388`（仅 4×4 建造台与参考区，不含等候大厅与源模板区）；整场结束清理后执行 `/forceload remove -693 301 -562 388`。

## 设置与告示牌

| 告示牌 | 点击命令 | 说明 |
|---|---|---|
| 开始告示牌 | `/function blueprint/trystart` | 开始新一场（至少 1 人，受管理员开始校验） |
| 时间设置告示牌 | `/function blueprint/sign/time` | 循环 30/60/90/120/180/240/300/360/420 秒，在 `~ ~ ~` 就地刷新第二行文本；仅管理员可切换，且仅游戏空闲时可设置 |

告示牌由用户手动摆放、不固定坐标；点击命令需以告示牌为执行位置（`~ ~ ~`）。

## 调试入口

调试命令位于 `minecraft:blueprint/debug/*`，详见 [`docs/data/blueprint.md`](../data/blueprint.md)：

- `/function blueprint/debug/status` 查看状态/队列/档案/玩家
- `/function blueprint/debug/force_complete`（以当前上场玩家身份执行）强制完成其当前样板
- `/function blueprint/debug/force_complete_all` 强制全部上场玩家完成当前样板
- `/function blueprint/debug/skip_sample` 跳过当前样板（清空建筑区与参考区并随机重抽，不计完成数）
- `/function blueprint/debug/set_time {seconds:30}` 设置每波秒数
- `/function blueprint/debug/force_wave_end` 强制结束当前波次
- `/function blueprint/debug/force_over` 强制结束整场进入最终结算
- `/function blueprint/debug/reset_self` 重置执行者自己的建造台
- `/function blueprint/debug/reset_all` 重置全部 16 个建造台
