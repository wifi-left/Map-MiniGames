# 抢尾巴（tail_tag）玩法

## 简介

- **人数**：2 人以上，不限人数（个人混战，个人独立计分）。
- **目标**：参考 Fall Guys `Tail Tag`。全员开局持有 1 条尾巴，左键攻击持尾玩家即可抢走其尾巴；被抢者失去尾巴并获得 2 秒保护（期间不可被再次抢夺，仍可去抢别人）；无尾者通过再次抢夺他人恢复尾巴。每名玩家最多持有 1 条尾巴（攻击者本已有尾巴时，被抢者失去、攻击者仍持有 1 条）。持尾期间每秒 +1 分，限时结束时按持有尾巴累计时间从高到低排名，同分并列。
- **无生命伤害**：玩家之间不扣血；全场持续获得抗性提升 25，不使用 `force_damage` 伤害玩家。为让同队玩家互击触发进度，对局中临时把队伍 `tail_tag` 的 `friendlyFire` 设为 `true`，其余时间恢复 `false`。
- **分类**：快捷开始「休闲类游戏」；已登记小游戏派对随机池（ID 68）。
- **预建 MC 队伍**：`tail_tag`（由用户手动执行 `/function dev/temp/tail_tag_team` 创建；游戏函数不执行 `team add` / `team remove`）。
- **尾巴表现**：仅用粒子尾迹（`minecraft:dust` 粒子，颜色按玩家 1..16 区分），不生成 `item_display` 等展示实体，不依赖 `map_resourcepack` 新材质。
- **计分**：持有时间复用公共计分板 `number`（玩家名 holder，存累计秒数）；不记录抢夺次数。颜色存于 `state` 计分项（玩家名 holder，仅本游戏对局中）。保护期倒计时存于 `board` 计分项（玩家名 holder，剩余刻）。不新增任何计分板项目。

## 进入与流程

- 加入：`/function tail_tag/join`（或快捷开始「休闲类游戏」/小游戏派对）。
- 等候大厅：overworld `(27, 32, -314)`，yaw `-90`。
- 开始：至少 2 名冒险模式玩家，由管理员/开始告示牌执行 `/function tail_tag/trystart`。
- 准备：5 秒倒计时期间参与者在旁观位以旁观模式等待；倒计时结束后恢复冒险模式、分配颜色、全员获得 1 条尾巴，并 `spreadplayers 27 -314 0 20 under 25 false @s` 分散出生后面向 `(27, 8, -314)`。
- 抢夺：左键命中持尾且未处于保护期的玩家 → 被抢者失去尾巴、获得 2 秒（40 刻）保护；攻击者获得尾巴（若本已有尾巴则仍持有 1 条）；
- 保护：2 秒内不可被再次抢夺；保护结束自动恢复可被抢夺状态。
- 计分：每名玩家持有尾巴期间每秒 `number +1`；无尾期间不加分。
- 结束：时间到（或全员离场）时结算；清理尾巴/保护状态，玩家转旁观回到旁观位；按 `number` 从高到低展示完整排名（同分并列）；派对模式下按最终名次给前 5 名依次 `+5/+4/+3/+2/+1`（并列同名次，仅带 `play.total` 的派对玩家生效）；5 秒后返回等候大厅/触发派对下一局。
- 中途加入：自动旁观当前对局，下一场可参加。
- 时长：默认 120 秒；时间设置告示牌循环 60/90/120/180 秒（仅管理员、仅空闲状态可设置）；管理员也可执行 `/function tail_tag/set_time {seconds:60}`。

## 场地坐标（overworld）

- 场地边界：`x 1..53、y 6..30、z -340..-288`（已建好、有围墙/边界、仅有小障碍无需特别处理）。
- forceload：`1 -340 53 -288`（结束/清理时 `forceload remove`）。
- 玩家出生：`spreadplayers 27 -314 0 20 under 25 false @s`，随后 `rotate @s facing 27 8 -314`。
- 旁观位置：`(27, 28, -314) yaw 0 pitch 90`。
- 等候大厅：`(27, 32, -314) yaw -90`。
- 静态场地不破坏方块、不做 clone；清理只移除游玩区域内的掉落物。

## 队伍与颜色

- 预建队伍 `tail_tag`：`friendlyFire false`（对局中临时 true）、`collisionRule never`、颜色 `aqua`、前缀 `[G] 抢尾巴 | `。
- 加入时按顺序分配 1..16 循环颜色（存于 `state` 计分项的玩家名 holder），每场开局重置颜色游标；粒子尾迹按颜色输出对应 RGB。

## 告示牌

告示牌由用户手动摆放，点击命令需以告示牌为执行位置（`~ ~ ~`）。

| 告示牌 | 点击命令 | 说明 |
|---|---|---|
| 开始告示牌 | `/function tail_tag/trystart` | 至少 2 人开始新一场（受管理员开始校验） |
| 时间设置告示牌 | `/function tail_tag/sign/time` | 循环 60/90/120/180 秒，在 `~ ~ ~` 就地刷新第二行文本；仅管理员可切换，且仅游戏空闲时可设置 |

## 清理

- 每局结束/重开/退出：清理尾巴/保护/命中临时标签、`number`/`state`/`board` 玩家计分、保护与进度、物品与效果；玩家回到等候/旁观位置；静态场地方块不变。
- 中途离场/掉线：`/trigger hub` 时大厅清物品/效果并由 `player:cleartags` 兜底清除 `tail_tag.*` 标签、计分、进度；掉线玩家下一 tick 起不在 `@a` 中。`tail_tag/tick` 在无人持尾时自动 `ensure_one` 补尾、无参与者时立即结算（准备阶段同样检测）。
- 全场抗性提升 25 由 `second.mcfunction` 每秒刷新。

## 调试入口

- `/function tail_tag/debug/help`：调试入口说明
- `/function tail_tag/debug/status`：查看状态/时间/人数/持有时间/颜色与尾巴状态
- `/function tail_tag/debug/set_time {seconds:10}`：设置剩余秒数
- `/function tail_tag/set_time {seconds:60}`：设置每局时长（下一场生效）
- `/execute as <玩家> run function tail_tag/debug/set_tail`：设置玩家持有尾巴
- `/execute as <玩家> run function tail_tag/debug/clear_tail`：清除玩家尾巴与保护状态
- `/execute as <玩家> run function tail_tag/debug/set_score {score:10}`：设置玩家持有时间分数
- `/execute as <玩家> run function tail_tag/debug/set_color {color:3}`：设置玩家颜色（1..16）
- `/function tail_tag/debug/force_over`：强制结算
- `/function tail_tag/debug/reset`：清场重置并返回等候大厅
