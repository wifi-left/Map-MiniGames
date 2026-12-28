# 收集类游戏（finder）· 采蜜大作战模式

## 简介

- 收集类游戏（`finder`）是双模式入口：模式 `0` = 彩蛋猎人（原有玩法，完全保留），模式 `1` = 采蜜大作战。
- **人数**：2 人以上，不限人数，个人混战。
- **目标**：用玻璃瓶/剪刀对蜂箱、蜂巢采蜜，回到交付点一次性交付计分（蜂蜜瓶 +1 分、蜜脾 +2 分）；未烟熏采危险蜂巢会激怒蜜蜂，玩家之间也能互相攻击抢蜜。限时内个人得分最高者获胜，同分并列。
- **分类**：快捷开始显示名「收集类游戏」（模式牌切换双模式，默认彩蛋猎人）；小游戏派对拆成「收集类游戏·彩蛋猎人」与「收集类游戏·采蜜大作战」两个独立条目。
- **预建 MC 队伍**：复用现有 `finder` 队伍（不新建；游戏函数不执行 `team add` / `team remove`）。
- **相关系统**：单一游戏队伍 + 个人计分（ADR-0003）。

## 进入与流程

- 加入：`/function finder/join`（统一逻辑，不按 `finder.mode` 分支；先加入等候区，后在等待区用模式牌/派对条目设置 `finder.mode`）；等候大厅沿用 finder 现有位置。
- 开始：至少 2 名冒险模式玩家，由管理员/开始告示牌执行 `/function finder/trystart`（统一入口，不按模式分支）；模式区分在 `finder/start` 内按 `finder.mode` 进行（0 → `finder/collect/*` 采蜜流程，1 → 彩蛋猎人原流程）。
- 准备：5 秒倒计时期间参与者在旁观模式等待；结束后恢复冒险模式、传送到起点并发放 4 个玻璃瓶与 1 把剪刀（剪刀 4 次耐久，写在物品自带的 `max_damage=4` / `damage=0`，原版交互时自动扣耐久，归零自动损坏）。
- 采集：对节点使用玻璃瓶/剪刀，原版采集成功后由进度检测到，重置该节点蜂蜜等级与补充计时；危险蜂巢 → 在该蜂巢下方一格生成 1~3 只激怒蜜蜂追击采集者。
- 交付：点击交付交互实体一次性交付全部携带蜂蜜并立即计分，同时补满工具。
- 补给：点击工具交互实体重新领取/补满工具。
- 死亡：生命见底后掉落全部携带蜂蜜到地面（任何玩家可捡），转为旁观，3 秒后在起点满血复活；已交付分数保留。
- 结束：时间到或全员离场时结算，按个人得分展示排名（同分并列），5 秒后返回等候大厅/触发派对下一局。
- 中途加入：自动旁观，下一场可参加；玩家全程获得抗性提升 25（模拟伤害使用 `force_damage`，不受抗性影响）。
- 时长：默认 120 秒；时间设置告示牌循环 90/120/180 秒（仅管理员、仅空闲状态可设置），**彩蛋猎人与采蜜大作战共用** `finder.limit`（彩蛋猎人开局 `finder/step/timeout/true_start` 读取 `finder.limit + 1`，采蜜 `collect/resetover` 读取 `finder.limit`）。

## 场地坐标（overworld）

- 与彩蛋猎人共用同一场地：`x 20..148、y -45..-15、z 519..661`；静态场地，不破坏方块、不做 clone。
- 起点 / 死亡复活点：`120 -44 545 yaw 180 pitch 0`。
- 旁观位置：`120 -20 545 yaw 180 pitch 90`。
- 工具补给点：`121 -43 556`（交互实体中心 `121 -43.5 556`）。
- 交付点：`119 -43 556`（交互实体中心 `119 -43.5 556`）。
- forceload：`148 519 20 661`（与彩蛋猎人共用）。

## 蜂巢节点（31 个）

- **100% 安全蜂箱 6 个**（`beehive`）：`(113,-44,536)`、`(113,-44,535)`、`(113,-44,534)`、`(113,-44,528)`、`(113,-44,527)`、`(113,-44,526)`；始终安全不激怒蜜蜂；开局蜂蜜等级固定 5，采后不自动补充。
- **带营火安全蜂巢 3 个**（`bee_nest`）：`(125,-42,525)`、`(125,-42,535)`、`(142,-42,535)`；安全不激怒蜜蜂；开局随机 1..5，按 1~5 秒/级补到 5。
- **危险蜂巢 22 个**（`bee_nest`）：见 `finder/collect/nodes/config.mcfunction`（编号 9..30）；开局随机 3..5，按 1~5 秒/级补到 5；采集会激怒蜜蜂。
- **模拟蜜蜂采蜜**：安全蜂箱不补充；带营火蜂巢与危险蜂巢独立随机 1~5 秒升 1 级（最高 5）。

## 计分与状态

- 个人得分计入 `finder.score`，名次计入 `finder.rank`，复活倒计时计入 `finder.respawn`。
- 蜂蜜瓶 +1 分、蜜脾 +2 分；交付时一次性结算并补满 4 瓶 + 满耐久剪刀。
- 全局状态：`finder.state`（0 空闲 / 1 加载 / 2 准备 / 3..99 对局 / 100 结算展示）、`finder.mode`（0 彩蛋猎人 / 1 采蜜大作战）、`finder.limit`（每局秒数）、`finder.prep`（准备秒数，默认 5）。
- 派对模式下按最终名次发放小游戏积分：第 1~5 名依次 `+5/+4/+3/+2/+1`（并列同名次；仅带 `play.total` 的派对玩家生效）；彩蛋猎人与采蜜大作战两种模式均在结算时调用 `minecraft:small_games/total/win_score`。

## 伤害

- 蜜蜂蜇刺：`entity_hurt_player` 进度检测 `source_entity = bee`，命中后固定 `damage 8 force_damage`；生命 ≤8 点转入模拟死亡；每 tick 清除参与者的中毒效果。
- 玩家互击：`player_hurt_entity` 进度检测 `dealt.min = 1.0`（非 `force_damage`），命中后由 `combat/apply_one` 对目标固定 `damage 2 force_damage`；生命 ≤2 点转入模拟死亡；玩家攻击本身不额外叠加原版伤害（原版伤害被抗性 25 抵消）。

## 告示牌

告示牌由用户手动摆放，点击命令需以告示牌为执行位置（`~ ~ ~`）。

| 告示牌 | 点击命令 | 说明 |
|---|---|---|
| 开始告示牌 | `/function finder/trystart` | 统一开始入口（不按模式分支）；模式区分在 `finder/start` 内；至少 2 人（受管理员开始校验） |
| 模式设置告示牌 | `/function finder/sign/mode` | 循环 彩蛋猎人(0) / 采蜜大作战(1)，默认彩蛋猎人，在 `~ ~ ~` 就地刷新第二行；仅管理员可切换，且仅游戏空闲时可设置 |
| 时间设置告示牌 | `/function finder/sign/time` | 循环 90/120/180 秒，默认 120，两种模式共用，在 `~ ~ ~` 就地刷新第二行；仅管理员可切换，且仅游戏空闲时可设置 |

## 清理

- 每局结束/重开/中止：清理蜜蜂、掉落物、交互实体与文字标签；恢复全部节点为空巢状态并重置补充计时；清理玩家工具、标签、计分与进度；取消 forceload。静态场地方块不变（仅恢复蜂巢 `honey_level`）。
- 中途离场由 `player:cleartags` 清理玩家标签、计分与进度；工具/蜂蜜等物品由返回大厅清包与重进大厅的 `clear @s` 兜底清理。

## 调试入口

- `/function finder/collect/debug/help`：调试入口说明
- `/function finder/collect/debug/status`：查看状态/模式/计时/人数/个人得分与名次
- `/function finder/collect/debug/set_mode {mode:1}`：设置模式（0 彩蛋猎人 / 1 采蜜大作战）
- `/function finder/collect/debug/set_time {seconds:30}`：设置剩余秒数
- `/function finder/collect/debug/set_honey {level:5}`：批量设置全部节点蜂蜜等级（0..5）
- `/function finder/collect/debug/set_node_honey {id:0,level:5}`：设置指定节点蜂蜜等级
- `/function finder/collect/debug/give_tools`：强制补满全体参与者工具
- `/function finder/collect/debug/add_score {score:3}`：给自己加分
- `/execute as <玩家> run function finder/collect/debug/bee_sting`：对玩家模拟一次蜂蜇（扣 8 点）
- `/function finder/collect/debug/cleanup`：清理蜜蜂与掉落物
- `/function finder/collect/debug/force_over`：强制结算当前对局
- `/function finder/collect/debug/reset`：强制清场并返回等候大厅
