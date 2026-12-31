# 节日游戏（festival）玩法

## 简介

「节日游戏」是与小游戏派对同级的快捷开始主界面入口（`category:"main"`），加入后等待区用**模式告示牌**切换两个节日玩法；小游戏派对随机池也有两个独立条目（前缀/分类 `[节日游戏]`，ID 72 / 73），分别直接进入对应模式。

两款模式共用同一 overworld 静态场地（`x 1..53`、`y 6..30`、`z -401..-349`），**同一时间只能开一个**，共同使用父入口 `festival/trystart`。静态场地不破坏方块、不做 clone。

- **人数**：两款均 2 人以上开始，个人混战/个人对战，**不设人数上限、不分队、不依赖队伍标签**。
- **预建 MC 队伍**：`festival`（由用户手动执行 `/function dev/temp/festival_team` 创建；游戏函数不执行 `team add` / `team remove`）。队伍属性：`friendlyFire false`、`collisionRule never`、颜色 `aqua`、前缀 `[G] 节日游戏 | `。
- **友伤**：等待区与春节模式保持 `friendlyFire false`；**元旦·烟花大战开局由 `firework/start` 改为 `friendlyFire true`**（否则同队玩家无法受到烟花伤害），结算/清理/返回时恢复 `false`。
- **模式**：`festival.mode board`：0 = 春节·红包雨（默认）、1 = 元旦·烟花大战。
- **时长**：两模式共用一块时间设置牌，档位循环 `短 / 中 / 长 / 超长`，对应秒数因模式而异（默认「中」）：
  - 春节·红包雨：短 60 / **中 90（默认）** / 长 120 / 超长 180 秒；
  - 元旦·烟花大战：短 120 / **中 180（默认）** / 长 240 / 超长 300 秒。

## 春节·红包雨（mode 0）

- 空域（`x 2..52`、`y 29`、`z -400..-350`）随机落下红包/福袋/炸弹，使用带标签的原版 `item` 掉落物（`Tags:["festival.drop"]`、`PickupDelay:32767s` 防止进入背包，自定义名牌、**全部发光**便于识别），自然下落。
- 概率与分值：普通红包 75%（纸张，随机 `+1~10` 分）、金色福袋 10%（金锭，随机 `+5~20` 分）、炸弹 15%（TNT，随机 `-1~-5` 分，最低 0 分）。
- **不主动清理**：掉落物初始 `Age:5400s`，由原版 `Age` 到 6000 刻时自然消失，总存活时间 30 秒（600 刻，落地后也会保留到寿命结束）。附近 1.5 格内的冒险模式参与者自动拾取，**不进入背包**，取最近的 1 人并销毁掉落物。
- 补充节奏：**每秒检测场上红包数量**，固定上限 32 个；若少于 32 则只补充 1 个（不递归、不批量补差值），直到场上有 32 个。
- 个人分数复用公共计分板 `number`（玩家名 holder）；结束按个人总分排名前 5 名，同分并列同名次，依次发放小游戏派对积分 `+5/+4/+3/+2/+1`（仅带 `play.total` 的派对玩家生效）。
- HUD：动作栏显示剩余时间与个人分数。

## 元旦·烟花大战（mode 1）

- 个人自由对战：除自己外所有其他参与者均为可命中目标，不依赖队伍标签。
- 每人原版 20 点生命值（`Health` 20 点制）；全场每秒刷新抗性提升 25（`resistance 25`）抵消原版/环境/烟花爆炸本体伤害，模拟扣血统一用 `minecraft:force_damage`（抗性 25 不免疫 `force_damage`）。
- 开局每人发放：**红色皮胸甲（`leather_chestplate[dyed_color=16711680,enchantments={binding_curse:1},attribute_modifiers=[{type:"attack_damage",amount:-1,operation:"add_multiplied_base"}]]`，绑定诅咒 + 攻击伤害 -100%）**、主手不毁弩（`crossbow[unbreakable={},enchantments={quick_charge:2},custom_data={festival:1}]`，快速装填 II）和副手带 1 个爆裂效果的烟花火箭（**必须放在副手才能装填**）；每 tick 检查存活玩家，用 `armor.chest` 检查红衣服、用 `items entity @s minecraft:player_inventory` 检测背包内是否有弩、用 `weapon.offhand` 检测副手烟花火箭，缺少时自动补发（常驻/不卡弹）。
- 命中判定：进度 `festival/firework_hit`（`minecraft:entity_hurt_player`）过滤伤害类型 `minecraft:fireworks`、`source_entity` 为其他 `festival.play` 玩家（`distance.absolute.min=0.01` 排除自伤），撤销进度后由 `festival/adv/firework_hit` 调用 `festival/firework/hit`。
- 每命中一枪固定扣 5 点：读原版 `Health`，剩余 `<= 5` 时模拟淘汰（不直接 `damage` 致死），否则 `damage @s 5 minecraft:force_damage`。4 次命中（20 血）淘汰转旁观并回旁观位。
- 淘汰时按淘汰时剩余存活冒险玩家人数发放积分（参考 `pigfight`）：剩余 1/2/3/4 人分别 `+4/+3/+2/+1`，剩余 0 人 `+5`。
- 最后存活者（存活冒险玩家人数 `<= 1`）立即整场结算；时间到仍未分出时，仍存活者按剩余生命从高到低排名，同血量并列同名次，前 5 名依次 `+5/+4/+3/+2/+1`（最高血量并列即并列第一/平局）；若本场无人存活显示平局。
- HUD：动作栏显示存活人数 / 个人生命 / 剩余时间。

## 进入与流程

- 加入：`/function festival/join`（快捷开始「节日游戏」/ 小游戏派对条形目）。
- 等候大厅：overworld `(27, 32, -375)`，yaw `-90`，pitch `0`。
- 开始：至少 2 名冒险模式玩家后，由管理员/开始告示牌执行 `/function festival/trystart`（沿用 `admin/play/canplay` 校验）；两模式共用父入口。
- 准备：默认 5 秒倒计时；参与者在旁观位 `(27, 28, -375)` 旁观等待。倒计时结束后恢复冒险模式并 `spreadplayers 27 -375 0 20 under 15 false` 随机出生，进入对局。
- 中途加入：自动旁观当前对局（`festival/spec`），下一场可参加；对局中非参与者触发 `trystart` 会走 `join` 自动旁观。
- 结束：时间到（或元旦仅剩 <=1 人存活、或全员离场）进入结算；清理掉落物/烟花/弩/状态/分数并转旁观回 `(27, 28, -375)`；5 秒后回等候大厅/触发派对下一局。
- 清理：`cleanup/world` 删除 `festival.drop` 掉落物、竞技场范围掉落物与烟花火箭；`cleanup/players` 清物品/效果/`number`/标签；`over/tp` 与 `abort` 移除 forceload `1 -401 53 -349`。

## 场地坐标（overworld，静态场地，不 clone）

| 项 | 坐标 |
|---|---|
| 等候大厅出生点 | `27 32 -375`（yaw -90） |
| 房间边界 | `x 1..53`、`y 6..30`、`z -401..-349` |
| 开局随机出生 | `spreadplayers 27 -375 0 20 under 15 false @a[tag=festival.play,gamemode=adventure]` |
| 旁观位置 | `27 28 -375`（yaw 0、pitch 90） |
| 春节红包空域生成区 | `x 2..52`、`y 29`、`z -400..-350` |
| forceload / 区块检查点 | forceload `1 -401 53 -349`；loaded 检测 `27 15 -375` |

## 告示牌（用户手动摆放）

告示牌点击命令需以告示牌为执行位置（`~ ~ ~`）：

| 告示牌 | 点击命令 | 说明 |
|---|---|---|
| 开始告示牌 | `/function festival/trystart` | 至少 2 人开始当前模式新一场（受管理员开始校验） |
| 模式切换牌 | `/function festival/sign/mode` | 循环切换 `春节·红包雨(0)` / `元旦·烟花大战(1)`，就地刷新第二行；仅管理员、仅空闲可切 |
| 时间设置牌 | `/function festival/sign/time` | 循环切换 `短/中/长/超长` 并就地刷新第二行（牌面只显示档位，不显示具体秒数；换算秒数见上表，点击时聊天提示给出当前模式对应秒数）；仅管理员、仅空闲可切；两模式共用 |

## 调试入口（位于 `festival/debug/`，与正式流程隔离）

- `/function festival/debug/help`：调试入口说明
- `/function festival/debug/status`：查看状态/模式/时长档位/时长/剩余时间/已进行秒数/准备倒计时/人数/存活/场上红包数/上限/本次补充数/自己的分数与当前生命
- `/function festival/debug/set_mode {mode:0}`：设置模式（仅空闲；0 春节 / 1 元旦）
- `/function festival/debug/set_time_setting {setting:1}`：设置时长档位（仅空闲；0 短 / 1 中 / 2 长 / 3 超长）
- `/function festival/debug/set_time {seconds:10}`：设置对局剩余秒数（对局中）
- `/execute as <玩家> run function festival/debug/set_score {score:5}`：设置玩家春节分数
- `/function festival/debug/force_spawn {kind:1}`：春节对局中在空域随机位置强制生成掉落物（1 普通红包 / 2 金色福袋 / 3 炸弹）
- `/execute as <玩家> run function festival/debug/force_hit`：元旦对局中强制命中该玩家（扣 5 血/淘汰）
- `/execute as <玩家> run function festival/debug/force_damage {amount:5}`：元旦对局中强制 `force_damage` 扣血
- `/function festival/debug/force_over`：强制整场结算
- `/function festival/debug/reset`：清场重置并返回等候大厅

## 已知待游戏内验收项

- 未自动启动客户端/服务端测试；请 `/reload` 后按上表与验收清单进游戏验证。
- 需要确认 `entity_hurt_player` 进度在抗性提升 25（伤害被减为 0）时仍触发（`fireworks` 伤害事件照常触发进度），以及带 1 个爆裂效果的烟花火箭命中其他玩家时 `source_entity` 归属射手且自伤被距离条件排除。
- 需要确认掉落物 `PickupDelay:32767s` 下玩家无法将其吸进背包，且 1.5 格内触碰拾取、30 秒（`Age:5400s` 到原版 6000 刻）自然消失、固定上限 32 个且每秒只补 1 个符合预期。



