# 掉落（platform_drop）玩法

## 简介

- **人数**：2 人以上，不限人数（第 17 人起颜色 1-16 循环复用，分数仍按个人记录）。
- **目标**：从顶部 8 个出生点自由跳下，落入 21×21 水池的水格得 1 分并把该水格染成自己的颜色；落入方块、已有羊毛或池外不加分并立即传回顶部。限时内个人得分最高者获胜，同分并列。
- **分类**：快捷开始「休闲类游戏」；已登记小游戏派对随机池。
- **预建 MC 队伍**：`platform_drop`（由用户手动执行 `/function dev/temp/platform_drop_team` 创建；游戏函数不执行 `team add` / `team remove`）。
- **相关系统**：单一游戏队伍 + 个人计分，不分阵营（ADR-0003）。

## 进入与流程

- 加入：`/function platform_drop/join`（或快捷开始/小游戏派对）。
- 等候大厅：overworld `(-367, 21, 365)`。
- 开始：至少 2 名冒险模式玩家，由管理员/开始告示牌执行 `/function platform_drop/trystart`。
- 准备：5 秒倒计时期间参与者在旁观位置以旁观模式等待；倒计时结束后恢复冒险模式并传送到顶部 8 个出生点之一（按颜色预先分散），可自由跳下，不强制下落。
- 落地：活动区域内低于顶部出生点平台（`y -60..10`）进入判定；脚下是水 → +1 分、水格变玩家色羊毛、累计已转化水格 +1 并显示反馈，立即传回顶部（轮换下一个出生点）；已落地且脚下不是水（方块/羊毛/池外绿宝石块或屏障/围墙顶）→ 失败不加分并立即传回顶部。
- 结束：时间到或 441 个水格全部转化时提前结束；按个人得分展示排名（同分并列），5 秒后返回等候大厅/触发派对下一局。
- 中途加入：自动旁观当前对局，下一场可参加；玩家全程获得抗性提升 25 防止摔落伤害。
- 时长：默认 120 秒；时间设置告示牌循环 60/90/120/180 秒（仅管理员、仅空闲状态可设置）；管理员也可执行 `/function platform_drop/set_time {seconds:60}`。

## 场地坐标（overworld）

- 水池：`x -377..-357、y=-59、z 355..375`（21×21，共 441 个水格），池底 `y=-60` 为钻石块。
- 重置：`fill -377 -59 355 -357 -59 375 minecraft:water`，不做 clone。
- 统一顶部 8 个起跳出生点（y=12 为海晶灯，y=13 站立）：
  - `(-371, 13, 365)`
  - `(-370, 13, 362)`
  - `(-367, 13, 361)`
  - `(-364, 13, 362)`
  - `(-363, 13, 365)`
  - `(-364, 13, 368)`
  - `(-367, 13, 369)`
  - `(-370, 13, 368)`
- 活动范围：`x -383..-351、y -60..20、z 349..381`；forceload `-383 349 -351 381`。
- 旁观位置：`(-367, 10, 365) yaw 0 pitch 90`。

## 颜色与计分

- 加入时按顺序分配 1..16 循环颜色，头戴绑定诅咒的对应颜色羊毛；羊毛颜色顺序：白、橙、品红、淡蓝、黄、黄绿、粉红、灰、淡灰、青、紫、蓝、棕、绿、红、黑。
- 转化水格使用与头饰相同的颜色羊毛。
- 个人得分计入 `platform_drop.score`，名次计入 `platform_drop.rank`，颜色计入 `platform_drop.color`，出生点轮换索引计入 `platform_drop.spawn`（0..7）。
- 全局状态：`platform_drop.state`（0 空闲 / 1 加载 / 2 准备 / 100 结算展示）、`platform_drop.limit`（每局秒数）、`platform_drop.converted`（已转化水格数）。

## 告示牌

告示牌由用户手动摆放，点击命令需以告示牌为执行位置（`~ ~ ~`）。

| 告示牌 | 点击命令 | 说明 |
|---|---|---|
| 开始告示牌 | `/function platform_drop/trystart` | 至少 2 人开始新一场（受管理员开始校验） |
| 时间设置告示牌 | `/function platform_drop/sign/time` | 循环 60/90/120/180 秒，在 `~ ~ ~` 就地刷新第二行文本；仅管理员可切换，且仅游戏空闲时可设置 |

## 清理

- 每局结束/重开用 `fill` 将水池区域回填为水，清理游玩区域掉落物、临时效果、颜色头饰、标签与玩家计分。
- 中途离场由 `player:cleartags` 调用 `platform_drop/leave` 清理。

## 调试入口

- `/function platform_drop/debug/help`：调试入口说明
- `/function platform_drop/debug/status`：查看状态/时间/人数/已转化水格/个人得分颜色
- `/function platform_drop/debug/set_time {seconds:10}`：设置剩余秒数
- `/execute as <玩家> run function platform_drop/debug/set_color {color:3}`：设置玩家颜色（1..16）并刷新头饰
- `/function platform_drop/debug/convert_cell {x:-367,y:-59,z:365,color:1}`：直接把指定水格转化为颜色羊毛并累计转化数
- `/function platform_drop/debug/fill_water`：用 `fill` 将水池回填为水
- `/function platform_drop/debug/force_over`：强制结算
- `/function platform_drop/debug/reset`：清场重置并返回等候大厅
