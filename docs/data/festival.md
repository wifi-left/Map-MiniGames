# 节日游戏（festival）数值与数据结构

## 计分板（仅使用公共 `state` / `board` / `number` / `temp`，不新增任何计分项）

- `state`：`festival.state state` — 0 空闲 / 1 加载 / 2 准备 / 3..99 对局 / 100 结算展示。
- `board`（假名 holder，不存玩家/实体数据）：
  - 配置默认值（`map_main/setup` → `festival/setup` 只补缺失）：
    - `festival.mode` = 0 春节·红包雨 / 1 元旦·烟花大战（默认 0）
    - `festival.time.setting` = 0 短 / 1 中（默认）/ 2 长 / 3 超长
    - `festival.cfg.prep_seconds` = 5
    - `festival.cfg.min_players` = 2
  - 运行时：
    - `festival.limit` — 本局时长（秒），由 `calc_limit` 按模式与档位换算
    - `festival.time` — 对局剩余秒数；`festival.elapsed` — 已进行秒数；`festival.phase` — 准备倒计时秒数
    - `festival.pcount` — 本场参与者计数（准备阶段校验）
    - `festival.alive` — 元旦存活冒险玩家人数（每 tick 重算）
    - `festival.drop.count` — 每秒统计的场上红包数量（固定目标 32 个）
    - `festival.drop.kind` — 当前判定/生成的掉落物种类（1/2/3）
    - `festival.rank.max` / `festival.rank.tmp` — 排名临时值
    - `festival.setting.tmp` / `festival.setting.valid` — 设置牌与调试校验临时值
- `number`（玩家名 holder）：
  - 春节·红包雨：个人总分（普通红包随机 +1~10、金色福袋随机 +5~20、炸弹随机 -1~-5 最低 0），结算按总分排名；
  - 元旦·烟花大战：对局中不使用（血量直接读原版 `Health`）；结算时由 `over/convert_hp` 临时把存活玩家 `Health` 写入 `number` 作为排名键（淘汰玩家不参与结算排名）。
- `temp`（函数内临时值）：`festival.hp`（读原版 Health）、`festival.leftplayer`（淘汰时剩余存活人数）等。父调用结束即失效，无需手动清理。

## 时长档位表（`festival/calc_limit.mcfunction`）

| 档位 `festival.time.setting` | 0 短 | 1 中（默认） | 2 长 | 3 超长 |
|---|---|---|---|---|
| 春节·红包雨（mode 0） | 60 秒 | 90 秒 | 120 秒 | 180 秒 |
| 元旦·烟花大战（mode 1） | 120 秒 | 180 秒 | 240 秒 | 300 秒 |

## 春节·红包雨数值

- 生成空域：`x 2..52`、`y 29`、`z -400..-350`（`spawn_one` 每次用 `random value` 写入 `storage minecraft:temp festival_drop.x/z`，宏函数 `redpacket/summon_*.mcfunction` 生成）。
- 补充：`second` 每秒调用 `redpacket/second`：统计场上 `@e[type=item,tag=festival.drop]` 数量 `festival.drop.count`；固定目标上限 32 个，若 `count < 32` 则调用 `spawn_one` **只生成 1 个**（不递归、不批量补差值）；达到或超过 32 个时不清理、不补充。
- 掉落物：
  - 普通红包 75%：`paper`，`custom_data={festival:1,festival_kind:1}`，名牌「红包」，随机 `+1~10`；
  - 金色福袋 10%：`gold_ingot`，`custom_data={festival:1,festival_kind:2}`，名牌「金色福袋」，随机 `+5~20`；
  - 炸弹 15%：`tnt`，`custom_data={festival:1,festival_kind:3}`，名牌「炸弹」，随机 `-1~-5`（最低 0）。
- 实体：`Tags:["festival.drop"]`、`PickupDelay:32767s`、`Age:5400s`、`CustomNameVisible:1b`、`Glowing:1b`（三种掉落物全部发光）。
- 消失：**不主动清理**；26.4 的 `item` 实体在 `Age >= 6000` 刻时由原版自动丢弃（`Age:5400s` 起算 → 600 刻 = 30 秒后消失），落地后同样保留到 30 秒寿命结束。拾取：1.5 格内最近冒险模式参与者，`pickup` 用 `random value` 取随机分值（`festival.score.gain temp`）并结算到 `number` 后 `kill` 掉落物。
- 排名给分（`over/redpacket`）：前 5 名 `win_score 5/4/3/2/1`，同分并列同名次（`rank/highest` 一轮取所有同分者）。

## 元旦·烟花大战数值

- 初始生命：原版 `Health = 20`；命中一次固定扣 5 点（`damage @s 5 minecraft:force_damage`），4 次命中（剩余 5 点时下一枪）淘汰。
- 保护：`second` 每秒 `effect give @a[team=festival] minecraft:resistance 2 25 true`；`force_damage` 自带 `bypasses_armor/bypasses_cooldown/bypasses_resistance`，仍能扣血。
- 命中检测：`advancement/festival/firework_hit.json`（`entity_hurt_player`）：
  - `damage.type.tags`：`id:"minecraft:fireworks", expected:true`；
  - `damage.source_entity`：`entity_type:"player"`、`entity_tags.any_of=["festival.play"]`、`distance.absolute.min=0.01`（排除自伤）；
  - `player.predicate.entity_tags.any_of=["festival.play"]`；
  - `rewards.function:"festival/adv/firework_hit"`（先 `advancement revoke @s only festival/firework_hit` 再调 `firework/hit`）。
- 装备：红色皮胸甲 `leather_chestplate[dyed_color=16711680,enchantments={binding_curse:1},attribute_modifiers=[{type:"attack_damage",amount:-1,operation:"add_multiplied_base",id:"festival_no_attack"}],custom_data={festival:1,festival_armor:1}]`（绑定诅咒 + 攻击伤害 -100%，放 `armor.chest`）；主手弩 `crossbow[unbreakable={},enchantments={quick_charge:2},custom_data={festival:1}]`；副手烟花火箭 `firework_rocket[fireworks={flight_duration:1,explosions:[{shape:"small_ball",colors:[I;16711680],has_trail:0b,has_twinkle:0b}]},custom_data={festival:1}]`（必须副手，否则无法装填）。每 tick 对存活玩家用 `armor.chest` 检测胸甲、用 `execute unless items entity @s minecraft:player_inventory crossbow[custom_data~{festival:1}]` 检测弩并 `give` 补发、用 `weapon.offhand` 检测副手烟花并 `item replace ... weapon.offhand` 补发。
- 友伤：元旦开局 `firework/start` 执行 `team modify festival friendlyFire true`；结算 `over/over`、清理/重开/返回大厅恢复 `friendlyFire false`（春节与等待区保持 `false`）。
- 淘汰给分（`firework/eliminate`，参考 `pigfight/died`）：淘汰后统计剩余存活冒险玩家人数 `festival.leftplayer temp`：0→5、1→4、2→3、3→2、4→1；剩余 ≤1 立即 `over/over`。
- 结束判定：`tick`/`firework/tick` 中存活人数 ≤1 立即结算；`second` 时限归 0 调用 `over/over`；结算 `over/firework` 对存活者按剩余生命排名（`rank/highest`，同血量并列同名次）依次 `win_score 5/4/3/2/1`。

## 关键坐标/常量

| 用途 | 坐标/值 |
|---|---|
| 等待大厅 | `27 32 -375` yaw -90 |
| 旁观位置 / 加载等待位置 | `27 28 -375` yaw 0 pitch 90 |
| 场地 | `x 1..53`、`y 6..30`、`z -401..-349` |
| 开局散布 | `spreadplayers 27 -375 0 20 under 15 false @a[tag=festival.play,gamemode=adventure]` |
| forceload | `1 -401 53 -349` |
| 区块 loaded 检测 | `27 15 -375` |
| 清理包围盒 | `x=1,y=6,z=-401,dx=52,dy=24,dz=52` |
| 烟花火箭清理包围盒 | `x=0,y=0,z=-410,dx=60,dy=50,dz=80` |

## 函数地图

- 流程：`join` / `spec` / `trystart` / `start` / `try_reset` / `reset` / `reset/prepare_player` / `abort` / `resetover` / `second` / `tick` / `hud` / `hud_firework` / `setup` / `calc_limit` / `reset_board`。
- 设置牌：`sign/mode`、`sign/time`（时间牌第二行只显示档位文字 `短/中/长/超长`，不显示随模式变化的秒数）。
- 春节：`redpacket/{tick,spawn_one,check,pickup,second}`、`redpacket/summon_{normal,gold,bomb}`（宏，参数来自 `storage minecraft:temp festival_drop`）。
- 元旦：`firework/{start,give_kit,refill,tick,hit,eliminate}`、`adv/firework_hit`、`advancement/festival/firework_hit.json`。
- 结算：`over/{over,redpacket,firework,convert_hp,tp}`、`rank/{calc_max,is_me,highest}`。
- 清理：`cleanup/{world,players}`。
- 调试：`debug/{help,status,show_hp,set_mode,set_time_setting,set_time,set_score,force_spawn,force_hit,force_damage,force_over,reset}`。
- 队伍创建：`datapacks/develop/data/minecraft/function/dev/temp/festival_team.mcfunction`（用户手动执行）。

## 全局接线

- `map_main/setup.mcfunction`：`scoreboard players add festival.state state 0` + `function minecraft:festival/setup`（不新增 `festival.*` 计分项）。
- `map_main/main.mcfunction`：`execute if score festival.state state matches 1.. in overworld run function minecraft:festival/tick`。
- `map_main/seconds/3.mcfunction`：`execute if score festival.state state matches 1.. in overworld run function minecraft:festival/second`。
- `lobby/quickplay/quickplay_lists.mcfunction`：`category:"main"` 新增「节日游戏」入口，`join:"function festival/join"`。
- `small_games/total/games/all_total_games.mcfunction`：新增两个条目（id 72 春节·红包雨、id 73 元旦·烟花大战），`prefix:"[节日游戏]"`、`state_var:"festival.state state"`，`start_func` 先设置 `festival.mode board` 0/1，再 `festival/join`、`festival/trystart`。
- `utils/data/player/function/cleartags.mcfunction`：登记 `festival.play` / `festival.win` / `festival.tobecalc` 标签与 `advancement revoke @s only festival/firework_hit`（`number` 已有全局 reset）。
- 自检：`python debug/scripts/festival_check.py .`。



