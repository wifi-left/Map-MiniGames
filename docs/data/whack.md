# 打地鼠（whack）数值与数据结构

## 计分板（公共复用：`state` / `board` 只存假名全局数据，个人分数存 `number`；另有一个开局临时计分项）

- `state`：
  - `whack.state`：0 空闲 / 1 场地加载 / 2 准备 / 3 对局进行中 / 100 结算展示。
  - `state` / `board` 仅允许假名 holder 存全局状态与数据，**禁存玩家或实体数据**。
- `board`：
  - 配置（只补缺失，不覆盖）：
    - `whack.limit`：每局时长（秒），默认 `90`；时间告示牌循环 `60/90/120`；
    - `whack.cfg.prep_seconds`：准备倒计时秒数，默认 `5`；
    - `whack.cfg.min_players`：最少开始人数，默认 `2`；
    - `whack.cfg.target_life`：目标存活刻数，默认 `40`（2 秒；旧默认 `30`/`60` 会在 `/reload` 时自动迁移为 `40`）；
    - `whack.cfg.bomb_cd`：误打炸弹个人冷却刻数，默认 `20`（1 秒）；
    - `whack.cfg.spawn_hi0` / `whack.cfg.spawn_lo0`：对局开始出现间隔上限/下限（刻），默认 `24` / `16`（1.2–0.8 秒）；
    - `whack.cfg.spawn_hi1` / `whack.cfg.spawn_lo1`：对局结束出现间隔上限/下限（刻），默认 `10` / `7`（0.5–0.35 秒）；
    - `whack.cfg.rank_interval`：排行榜公告间隔（秒），默认 `15`。
  - 运行时：
    - `whack.phase`：准备剩余秒数；
    - `whack.time`：对局剩余秒数；
    - `whack.elapsed`：对局已进行秒数（驱动生成间隔加速）；
    - `whack.active`：当前在场目标数（0..2）；
    - `whack.spawn.timer`：距离下一次生成尝试的剩余刻数；
    - `whack.spawn.lo` / `whack.spawn.hi` / `whack.spawn.span`：当前出现间隔下限/上限/幅度（span = hi - lo）；
    - `whack.spawn.attempts`：随机选空置洞口的重试计数（最多 32 次）；
    - `whack.pcount`：本场参与者人数；
    - `whack.setting.tmp` / `whack.setting.valid`：告示牌循环与调试参数校验临时值；
    - `whack.rank.max` / `whack.rank.tmp`：排名逐个取最高分的临时值（参考 `fishing/calc/highest`）；
    - `whack.rank.timer`：距离下一次排行榜公告的剩余秒数（初始为 `rank_interval`，归零后触发 `show_rank` 并重置）；
    - `whack.tmp.slot`：当前操作/选中的洞口编号（1..16）；
    - `whack.tmp.type`：当前目标类型（1 普通 / 2 金色 / 3 炸弹）；
    - `whack.tmp.occ`：随机选洞时“该洞口是否已占用”的临时值；
    - `whack.tmp.roll`：类型概率随机值（1..100）；
    - `whack.tmp.cap` / `whack.tmp.pcount`：本 tick 的人数与并发上限（1 或 2）；
    - `whack.tmp.rnd` / `whack.t.r` / `whack.t.k`：interval 随机与缩放临时值；
    - `whack.t.a` / `whack.t.b`：间隔线性缩短计算临时值。
  - 洞口状态（假名 holder，1..16 对应 16 个洞口）：
    - `whack.slot.<i>.st`：`0` 空置 / `1` 有目标在场；
    - `whack.slot.<i>.rev`：在场目标剩余存活刻数（40 → 0）。
- `number`：
  - 玩家名 holder：个人总分（初始 0；普通 +1、金色 +2、炸弹 -1 最低 0；整场排名唯一依据）。
- 临时计分项 `whack.cd`（dummy，玩家名 holder）：
  - 值：炸弹冷却剩余刻（`1..20`，每 tick 递减到 0；冷却中攻击无效且目标保留）。
  - 生命周期：`start.mcfunction` 执行 `scoreboard objectives add whack.cd dummy "打地鼠|炸弹冷却刻"` 创建；`over/tp.mcfunction`、`abort.mcfunction`、`debug/reset.mcfunction` 执行 `scoreboard objectives remove whack.cd` 删除；分数随删除自动清除，不放入 `player:cleartags` reset。
- `temp`：interaction 点击解析 UUID（`UUID.target.0..3` / `UUID.0..3`），用后即失效。

## 玩家标签

- `whack.cd` 参与者标记：`start` 将非参与者设为 `-1`、本场冒险模式参与者设为 `0`，对局中 0.. 即本场参与者；不再使用 `whack.play` 标签。
- `whack.clicker`：本 tick 解析出的 interaction 左键攻击者（临时，每次解析前清空）。
- `whack.tobecalc`：尚未结算排名的候选者（结算时逐个取最高分后移除）。
- `whack.win`：本轮取出的最高分并列者（结算发分后移除）。
- 全部登记到 `player:cleartags` 兜底清理。

## 实体数据

- 目标 `item_display`：
  - 标签 `whack.disp`、`whack.slot.<i>`；位置 `(x+0.5, -60.6, z+0.5)`；
  - 物品来自回退基础物品 + `custom_model_data.floats[0]=1`：
    - 普通：`minecraft:rabbit_spawn_egg`（模型 `item/whack/normal`）
    - 金色：`minecraft:golden_carrot`（模型 `item/whack/gold`）
    - 炸弹：`minecraft:tnt`（模型 `item/whack/bomb`）
  - `item_display:"fixed"`、`billboard:"vertical"`、`scale:1.2`、`NoGravity:1b`、`brightness:{sky:15,block:15}`。
- 目标 `interaction`：
  - 标签 `whack.target`、`whack.slot.<i>`；位置 `(x+0.5, -61.0, z+0.5)`；
  - `width:1.2f,height:1.6f,response:true,NoGravity:1b`；
  - `data:{whack:{slot:<i>,type:<1|2|3>}}` 记录洞口编号与目标类型；
  - 左键攻击者 UUID 由 MC 写入 `attack.player`，`click/handle` 读取并 `data remove entity @s attack` 消费。

## 16 个洞口编号与坐标

| 编号 | `(x, -61, z)` | 编号 | `(x, -61, z)` | 编号 | `(x, -61, z)` | 编号 | `(x, -61, z)` |
|---|---|---|---|---|---|---|---|
| 1 | `-458, 198` | 5 | `-458, 202` | 9 | `-458, 206` | 13 | `-458, 210` |
| 2 | `-454, 198` | 6 | `-454, 202` | 10 | `-454, 206` | 14 | `-454, 210` |
| 3 | `-450, 198` | 7 | `-450, 202` | 11 | `-450, 206` | 15 | `-450, 210` |
| 4 | `-446, 198` | 8 | `-446, 202` | 12 | `-446, 206` | 16 | `-446, 210` |

## 关键流程与规则

- 状态流程（`second` 每秒驱动）：
  - `state=1`：加载中提示；
  - `state=2`：`phase` 递减，归零 → `resetover`（恢复冒险、tp 玩家位、`time = limit`、`state=3`、初始化间隔 24/16 与生成计时 0）；
  - `state=3`：`time` 递减，归零 → `over/over`；`elapsed` 递增并按线性公式更新 `spawn.hi/lo/span`；`rank.timer` 递减，归零 → `show_rank`（聊天栏公告前 3 名并重置计时）；刷新玩家 HUD 与旁观提示；
  - `state=100`：结算展示。
- 每 tick 对局逻辑（`tick`）：
  1. 玩家 `whack.cd` 1.. 递减 1；
  2. 遍历 `whack.target` interaction，若存在 `attack.player` → `click/handle` 解析 UUID、读取 `data.whack.{slot,type}`，仅在 `state=3` 且攻击者为 `team=whack`、`whack.cd=0..` 的冒险玩家、`whack.cd <= 0` 时结算计分并立即 `slot/despawn`；冷却中/旁观/非参与者攻击被消费但无效；
  3. `slot/tick`：16 个在场目标 `rev` 递减，归零 → `slot/despawn`；
  4. `spawn/tick`：统计在局冒险玩家人数决定并发上限（`<8` → 1，`>=8` → 2）；已满则暂停；否则递减 `spawn.timer`，到 0 时随机选空置洞口（`pick_slot`）→ 随机类型（75% 普通 / 10% 金色 / 15% 炸弹）→ 创建展示与交互实体（`spawn/target` → `spawn/make`），随后按 `lo..hi` 随机设置下一次 `spawn.timer`。
- 生成间隔公式（`second`，`state=3`）：
  - `hi = hi0 - ceil((hi0 - hi1) * elapsed / limit)`
  - `lo = lo0 - ceil((lo0 - lo1) * elapsed / limit)`（除法结果向上取整，使最后一秒可达 `hi1/lo1`）
  - `span = hi - lo`；随机间隔 = `lo + floor(random(0..1000) * span / 1000)`。
- 计分与反馈（`click/score` / `click/bomb`）：
  - 普通：`number +1`、经验球音效 + happy_villager 粒子；
  - 金色：`number +2`、升级音效 + totem_of_undying 粒子；
  - 炸弹：`number -1`（仅当 `>=1`，最低 0）、`whack.cd = 20`、爆炸音效 + smoke 粒子。
- 排行榜公告（`show_rank`）：对局中每 15 秒（以及 `debug/show_rank`）执行；给 `team=whack` 且 `whack.cd=0..` 的冒险玩家打 `whack.tobecalc`，反复用 `rank/highest` 取当前最高分并列者输出第 1~3 名（名次 + 分数 + 玩家；使用 `team leave`/`team join` 临时离队避免队伍前缀），结束后清理 `whack.tobecalc`/`whack.win` 并重置 `whack.rank.timer`。
- 结算（`over/over`）：先 `cleanup/world` 清目标实体与洞口状态；队伍内 `whack.cd=0..` 参与者转旁观并 tp 到旁观位；用 `rank/highest` 逐轮取 `number` 最高分并列者，输出第 1~5 名并对 `whack.win` 调用 `minecraft:small_games/total/win_score {score:5/4/3/2/1}`（仅带 `play.total` 的派对玩家生效）；5 秒后 `over/tp` 复原状态、移除 forceload、派对触发下一局、清理玩家、删除 `whack.cd` 并让非派对玩家回等候大厅。

## 资源包资产

- `map_resourcepack/assets/minecraft/items/rabbit_spawn_egg.json`：`range_dispatch`（`custom_model_data`，`index:0`，`threshold:1` → `item/whack/normal`，fallback 原版 `rabbit_spawn_egg`）。
- `map_resourcepack/assets/minecraft/items/golden_carrot.json`：`range_dispatch`（threshold 1 → `item/whack/gold`，fallback 原版 `golden_carrot`）。
- `map_resourcepack/assets/minecraft/items/tnt.json`：`range_dispatch`（threshold 1 → `item/whack/bomb`，fallback 原版 `tnt`）。
- `map_resourcepack/assets/minecraft/models/item/whack/{normal,gold,bomb}.json`：`parent: minecraft:item/generated`，贴图 `minecraft:item/whack/<name>`。
- `map_resourcepack/assets/minecraft/textures/item/whack/{normal,gold,bomb}.png`：32×32 像素风目标贴图，由 `debug/scripts/gen_whack_assets.py` 生成。
