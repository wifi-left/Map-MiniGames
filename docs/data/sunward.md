# 阳光守卫战（sunward）数据与配置

> 配套玩法说明见 [docs/games/sunward.md](../games/sunward.md)。所有数值集中在 `datapacks/map_game_3rd/data/minecraft/function/sunward/setup.mcfunction`（计分板 `board` 假名），接受验收后可在此调整。

- 实体运行时数据统一存于实体 NBT 复合标签 `data.sunward`（全部 int），需要运算时先 `data get` 到 `temp` 假名，算完再 `store result entity ... int 1` 写回；不再使用实体专用计分板。`map_main/setup` 仅保留 `sunward.sel`（玩家选中塔位，dummy）与 `sunward.trigger`（对话触发，trigger）；旧存档残留的 22 个实体计分板可用 `dev/temp/sunward_remove_old_objectives` 清理。

## 场地与固定锚点

- 场地边界（overworld）：`x -677..-619, y -49..-20, z 31..141`；`forceload -677 31 -619 141`。
- 等候大厅：`-646 -42 14`（yaw 0）；旁观：`-648 -10 79`（yaw 180, pitch 90）。
- 进攻方出生点：`-648 -46 138`（yaw 180）；防守方出生点：`-648 -46 39`（yaw 0）。
- 核心锚点：`target` 方块 `(-648,-47,34)`，逻辑/展示实体在 `(-647.5,-46,34.5)` 上方。
- 召唤区（`zone/spawn.mcfunction` 生成 3 个 `interaction`，`width:5.0f,height:2.4f`）：
  - 路线 1（西）：中心 `(-668.5, -48, 123.5)`，绿宝石块 `x -671..-667, z 121..125`
  - 路线 2（中）：中心 `(-647.5, -48, 123.5)`，绿宝石块 `x -650..-646, z 121..125`
  - 路线 3（东）：中心 `(-626.5, -48, 123.5)`，绿宝石块 `x -629..-625, z 121..125`
- 召唤限制：每个召唤区以中心 ±6 格（12×12×12 正方体，x/y/z 三轴；选择器框尺寸沿 2r-1 口径取 11）内只要存在任意 `sunward.zombie`，该区即不能继续召唤（三个区互不影响）。
- 塔位（`tower/spawn_sites.mcfunction`，93 处，编号 1..93）：全部 `deepslate_gold_ore` 3×3 粗金块中心，锚点 `interaction` 位于 `(x+0.5, 金矿方块 y, z+0.5)`，`width:1.0f,height:1.4f`：
  - `y=-49`：列 `x=-674`（z 39,44,…,109）、`x=-669`（z 34）、`x=-664`（z 34,44,…,109）、`x=-653`（z 54..109 步长 5）、`x=-643`（z 54..109 步长 5）、`x=-632`（z 34,44..109 步长 5）、`x=-627`（z 34）、`x=-622`（z 39,44,49..109 步长 5）
  - `y=-47`（高架走廊）：`(-658,34/44)`、`(-653,34/44)`、`(-648,44)`、`(-643,34/44)`、`(-638,34/44)`
  - 位置由脚本 `debug/scripts/sunward_map_scan.py` 扫描存档核实。

## 路线路点（`route/*.mcfunction`，单位千分之一格，写入僵尸实体 NBT `data.sunward.tx/ty/tz`）

| 路线 | 路点序列（feet 坐标） |
|---|---|
| 1（西） | `(-668.5,-48,39.5)` → `(-662.5,-48,39.5)` → `(-662.5,-46,39.5)` → `(-658.5,-46,39.5)` → `(-647.5,-46,39.5)` → `(-647.5,-46,34.5)` |
| 3（东） | `(-626.5,-48,39.5)` → `(-632.5,-48,39.5)` → `(-632.5,-46,39.5)` → `(-636.5,-46,39.5)` → `(-647.5,-46,39.5)` → `(-647.5,-46,34.5)` |
| 2 东支路（`br.e`） | `(-647.5,-48,49.5)` → `(-626.5,-48,49.5)` → `(-626.5,-48,39.5)` → `(-632.5,-48,39.5)` → `(-632.5,-46,39.5)` → `(-636.5,-46,39.5)` → `(-647.5,-46,39.5)` → `(-647.5,-46,34.5)` |
| 2 西支路（`br.w`） | `(-647.5,-48,49.5)` → `(-668.5,-48,49.5)` → `(-668.5,-48,39.5)` → `(-662.5,-48,39.5)` → `(-662.5,-46,39.5)` → `(-658.5,-46,39.5)` → `(-647.5,-46,39.5)` → `(-647.5,-46,34.5)` |

- 路线 2 在生成时 `random value 1..2` 随机打上 `sunward.br.w` / `sunward.br.e` 标签，后续路点由 `route/set` 按标签分支。
- 移动机制（`zombie/move`）：每 tick 读取实体 `Pos ×1000` 与目标点，三轴均在 ±250 内则 `zombie/arrive` 推进 `data.sunward.zwp` 并重新加载路点；否则按轴（x 优先、其次 z、最后 y，轴选择容差同样为 ±250，避免 250..300 残差死区在分岔口卡死）以 `data.sunward.zspd`（千分之一格/tick）写入 `Motion[0..2]`，并按移动方向写入 `Rotation`（yaw：0=南、90=西、180=北、-90=东）使僵尸朝向行走方向。
- 转角校验：所有路点（含分岔口、楼梯前后转角）已按最大碰撞箱（史莱姆 `Size:2`，约 1.04 格宽）做 AABB 模拟验证；楼梯前升空点为 `x=-662.5`（西）/`x=-632.5`（东），与台阶留出安全间距。僵尸不再使用 `NoAI:1b`，而使用 `NoGravity:1b, Invulnerable:1b, Silent:1b, PersistenceRequired:1b, CanPickUpLoot:0b, DeathLootTable:"minecraft:empty"`，并用 `attributes` 将 `movement_speed / follow_range / attack_damage / attack_speed / jump_strength` 基数设为 0（移除 `NoAI` 以确保实体物理处理 `Motion`）。

### 几何适配说明（与 spec 半径数值的关系）

地图中每个塔位 3×3 粗金块中心到相邻路线中心线的横向距离**恒为 5 格**（路径中心与塔位列中心差 5.0），走廊高架段有 1 格高度差。因此：

- 僵尸—装置近战“接触/阻挡距离”统一取 **5.8 格（3D 距离）**（投掷僵尸为远程 16 格，与单体射手相同）：`sqrt(5² + 1²) ≈ 5.10` 到 `5.6` 均能命中相邻塔位装置，同时不会波及相邻 16 格外的其他路线塔位；
- 僵尸到核心近战攻击距离取 **2.9 格（3D）**（投掷僵尸为远程 16 格，与单体射手相同）；
- spec 中写着“范围 2/3/5”的装置/僵尸效果按接触目标口径落地：
  - 自爆僵尸：进入接触范围（装置 5.8 / 核心 2.9）即对目标造成 19 爆炸伤害后消失（爆炸视觉半径 2）；
  - 地雷爆破：僵尸进入 6 格内触发，对**触发者周围 4.5 格内**全部僵尸造成 45 伤害后地雷消失；
  - 投掷僵尸：远程攻击范围为装置 16 格 / 核心 16 格（与单体射手相同），每 2.2 秒造成 6 伤害；
  - 范围溅射：选 8 格内最近僵尸为目标，对目标周围 **6 格**内全部僵尸造成 4 伤害；
  - 单体射手/寒冰/穿透/修复的覆盖半径分别取 16 / 10 / 28 / 12（核心修复）与 8（装置修复），均能覆盖“同路”相邻塔位。

## 资源经济

| 计分项（`state` 假名） | 含义 |
|---|---|
| `sunward.sun` | 当前防守方共享阳光（每轮开始 = `sunward.cfg.start`，默认 50；被动 = `sunward.cfg.income`/秒，默认 +5；产能/击杀奖励/伤害转化；地雷单次爆炸收益上限为地雷最新价格的 80%） |
| `sunward.corrupt` | 当前进攻方共享腐化能量（每轮开始 = `sunward.cfg.start`，默认 50；被动 = `sunward.cfg.income`/秒，默认 +5；摧毁装置 +10；对装置每 10 伤害 +3；对核心每 5 伤害 +3） |
| `sunward.core.hp` / `sunward.core.max` | 当前核心剩余/最大生命（每轮开始 = `sunward.basehp`） |

- 击杀僵尸奖励（`zombie/death`）：通过 `reward/sun` 发放，`ztype` 1..2 与 9（普通/快速/小僵尸）+11；3..8（装甲/自爆/投掷/治疗召唤/破障/分裂）与 12..15（护盾/召唤/冲锋/刺客）+22；16..19（腐蚀/爆破/牧师/重生精英）+39；10（旧小Boss）+44；20（巨像）+66；11（旧大Boss）+88；21（天灾巨兽）+132。自爆僵尸自爆消失走 `explode_*`，不发放击杀奖励；重生精英首次死亡走 `revive`，不发放奖励。
- 防守方伤害转化阳光（`zombie/take_damage`）：装置对怪物造成的伤害每累计 5 点 +1 阳光，计入护盾吸收与实际扣除生命、不含溢出；累计值 `sunward.def.acc board` 在每轮 `round/begin` 清零。
- 地雷爆炸阳光上限（`tower/act_mine` + `reward/sun`）：爆炸期间启用 `#sunward.mineactive temp=1`，预算 `#sunward.minebudget temp = sunward.dcfg.cost.5 × 4 / 5`（地雷最新价格的 80%）；伤害转化与击杀奖励统一经 `reward/sun` 扣减预算，单次爆炸合计最多获得当前造价 80% 的阳光（当前造价 150，上限 120）。
- 攻击装置/核心奖励（`tower/damage_taken` / `core/damage`）：进攻方对装置累计每实际扣血 10 点 +3 腐化能量，对核心每实际扣血 5 点 +3 腐化能量；摧毁装置额外 +10。
- 队伍显示（`game/hud` → `macro/actionbar`）：行动栏按 `sunward.red` / `sunward.blue` 分别写入 `红队`（red）/`蓝队`（blue）并渲染完整行动栏，显示队伍、轮次、倒计时、双方资源与核心血量。
- 队伍胸甲（`player/prepare` → `player/team_chestplate`）：红队 `dyed_color=16711680` / 蓝队 `dyed_color=255` 的 `leather_chestplate`，带 `unbreakable={}` 与 `enchantments={"minecraft:binding_curse":1s}`，并通过 `attribute_modifiers` 提供 `attack_damage -1 (add_multiplied_base)`（攻击伤害 -100%）与 `armor +3`；不再对玩家执行 `/attribute`，`cleanup/players`（`over/tp`、`abort` 等）负责清空该胸甲槽位；中途 `/trigger hub` 由大厅 `clear` 清空。
- 经验等级显示（`game/hud` → `macro/xp`）：每秒（及每轮开始）把防守方玩家经验等级设为 `sunward.sun`、进攻方玩家设为 `sunward.corrupt`，并把经验条进度清零（`experience set @s 0 points`）；`over/over`、`cleanup/players` 将参与者经验等级与进度归零；`/trigger hub` 由 `player:cleartags` 的 `sunward` 段兜底归零。
- 对核心累计伤害奖励（`core/damage`）：写入 `sunward.atk.acc board`，每累计满 5 → `sunward.corrupt += 3` 并扣回 5 点已结算伤害；实际伤害不超过核心剩余生命。
- 对装置累计伤害奖励（`tower/damage_taken`）：实际伤害（不超过装置剩余生命）写入 `sunward.atk.devacc board`，每累计满 10 → `sunward.corrupt += 3` 并扣回 10 点已结算伤害（`#sunward.deal/#sunward.dq/#sunward.dbonus/#sunward.dconsume temp`）。
- 防守方伤害转化阳光：`zombie/take_damage` 将护盾吸收 + 实际扣除生命写入 `sunward.def.acc board`，每累计满 5 → `sunward.sun += 1` 并扣回 5；每轮开始归零。
- 防御装置摧毁奖励（`tower/destroy_impl`）：`sunward.corrupt += 10`。

## 装置配置（`sunward.dcfg.* board`）

| 类型 | 名称 | 造价 `cost.i` | 初始生命 `hp.i` | 基础效果值 `dmg.i` | 间隔 tick `int.i` | 效果说明（`tower/act_*.mcfunction`） |
|---:|---|---:|---:|---:|---:|---|
| 1 | 产能装置 | 50 | 22 | 11 | 100（5s） | `act_gen`：`sunward.sun += 值`；`happy_villager`/`end_rod` 特效 |
| 2 | 单体射手 | 75 | 33 | 3 | 14（0.7s） | `act_single`：16 格内最近僵尸受伤（优先最近）；`fx/beam_single` 光弹轨迹 + 命中 `crit` |
| 3 | 寒冰减速 | 75 | 28 | 1 | 36（1.8s） | `act_frost`：10 格内最近僵尸受伤并附加 `data.sunward.zslow=40`（速度 ×3/5）；`fx/beam_frost` 冰晶轨迹 + `snowflake` |
| 4 | 屏障 | 50 | 115 | 0 | 0 | 无主动效果（高生命阻挡） |
| 5 | 地雷爆破 | 150 | 1 | 45 | 每 tick | `act_mine`：6 格内发现僵尸触发，触发者周围 4.5 格内僵尸 45 伤害，随后 `vanish_impl` 消失；`explosion`/`large_smoke`/`flame`；单次爆炸阳光收益不超过地雷最新价格的 80%（`reward/sun` 统一封顶） |
| 6 | 修复装置 | 100 | 28 | 2 | 54（2.7s） | `act_repair`：优先治疗 12 格内受损核心，否则治疗 8 格内受损最近装置；`fx/beam_heal` + `heart` |
| 7 | 穿透射手 | 125 | 28 | 5 | 41（2.05s） | `act_pierce`：28 格内全部僵尸受伤；`fx/beam_pierce` 贯穿光束 + 全目标 `crit` |
| 8 | 范围溅射 | 125 | 28 | 4 | 27（1.35s） | `act_splash`：8 格内最近僵尸为目标，目标 6 格内全部僵尸受伤；`fx/beam_fire` + `flame`/`lava` |
| 9 | 破甲塔 | 90 | 33 | 25（易伤%） | 36（1.8s） | `act_vuln`：12 格内最近僵尸获得 5 秒易伤（受击伤害 +zvuln%） |
| 10 | 眩晕塔 | 100 | 28 | 2 | 90（4.5s） | `act_stun`：10 格内最近僵尸定身 40 tick（2 秒）并受伤 |
| 11 | 毒雾塔 | 85 | 28 | 3 | 27（1.35s） | `act_poison`：8 格内全部僵尸持续毒雾伤害 |
| 12 | 连锁闪电塔 | 130 | 28 | 6 | 41（2.05s） | `act_chain`：12 格内最近僵尸为主目标，6 格内额外 2 个目标连锁；`fx/beam_pierce` |
| 13 | 霜冻领域塔 | 100 | 33 | 1 | 18（0.9s） | `act_frost_field`：7 格内全部僵尸减速 40% 并受 1 伤害 |
| 14 | 增幅塔 | 130 | 33 | 15（每级 +%） | 0 | 无主动；`calc_dmg` 检测 8 格内增幅塔，按等级给周围装置伤害/效果 +15%/级 |
| 15 | 阳光金库塔 | 150 | 28 | 83 阳光 | 200（10s） | `act_vault`：周期产出大量阳光，等级缩放产量与间隔 |
| 16 | 群体修复塔 | 140 | 33 | 2 | 54（2.7s） | `act_group_repair`：修复 8 格内所有受损装置与 12 格内核心 |
| 17 | 泰坦炮塔（塔Boss） | 260 | 132 | 35 | 72（3.6s） | `act_titan`：12 格内最近僵尸高额单发伤害（重炮特效） |
| 18 | 天罚塔（塔Boss） | 320 | 110 | 25 | 108（5.4s） | `act_judgement`：12 格内最多 4 个僵尸各受 25 天罚伤害 |

- 伤害/效果缩放（`tower/calc_dmg.mcfunction`）：`Lv1=基础`；`Lv2=ceil(基础×3/2)=(基础×3+1)/2`；`Lv3=基础×2`。
- 生命缩放（`tower/upgrade_impl`）：`Lv2=ceil(基础×1.5)`；`Lv3=基础×2`；升级后生命回满。
- 施法间隔缩放（`tower/calc_int.mcfunction`）：`Lv1=基础`；`Lv2=ceil(基础×3/4)=(基础×3+3)/4`；`Lv3=ceil(基础×1/2)`；各主动装置（含新增 9/10/11/12/13/15/16/17/18）设置基础间隔后统一调用 `calc_int`。
- 增幅光环（`tower/calc_dmg`）：8 格内最近增幅塔（`dtype=14`）按等级提供 +15%/级（通过 `sunward.dcfg.dmg.14`），影响其范围内所有调用 `calc_dmg` 的装置伤害/效果。
- 升级费用：`Lv1→Lv2 = 造价`（50/75/100/125）；`Lv2→Lv3 = 造价×2`（100/150/200/250，累计 4×造价）。
- 装置随身数据（实体 NBT，路径 `data.sunward.<字段>`，全部 int）：`site`（塔位编号）、`dtype`、`lvl`、`hp`、`maxhp`、`cd`；塔位 `interaction` 存 `site`，`text_display`/`item_display` 存 `site` 供 `macro/dev_text` 用 NBT 选择器匹配。
- 展示：`item_display`（`item:{id:"minecraft:paper",components:{"minecraft:item_model":"minecraft:<原版物品通道>","minecraft:custom_model_data":{floats:[Nf]}}}`，通道与阈值见 `gen_sunward_assets.py` 的 `SUNWARD_CHANNEL_MODELS`，位于塔位锚点 `~ ~1.65 ~`）缩放 1.35（Lv2 1.65 / Lv3 1.95）+ `text_display`（位于 `~ ~2.9 ~`，名称/等级/❤生命，宏 `macro/dev_text` 刷新）。装置模型为各塔专属具象造型（32×32 材质图集逐面 UV，总高 ≤15.5 像素、底座约 4.5px 厚，Lv3 放大时底座下部嵌入平台）。`dtype` 2/3/7/9/17 五座正面塔在攻击触发时调用 `tower/face_target`（上下文 `at` 装置 marker、`facing` 目标 eyes）水平转向目标：用隐藏辅助 marker（tag `sunward.aim_helper`，世界清理时移除）读取 yaw 度数存入 `storage sunward:tmp` 的 `aim_deg`，经 `/compute` 求 sin/cos 后写回展示实体 `left_rotation=[0,-sin(Y/2),0,cos(Y/2)]`，插值 `interpolation_duration` 为 3 tick（约 0.15 秒）；该函数同时确保旧有展示实体的 `interpolation_duration` 被设为 3，全程不使用宏。核心展示同理使用 `paper` + `item_model="minecraft:beacon"` + `custom_model_data={floats:[1f]}`（指向 `base_core` 模型，不旋转）；核心 `text_display` 文本通过 `core/refresh_text` + 宏 `macro/core_name` 在生成、扣血、治疗时刷新（不依赖分数文本自动更新）。
- 攻击特效：`fx/beam_single|frost|pierce|fire|heal|melee|throw` 为固定步长粒子轨迹函数（调用前由 `execute at @s facing entity <目标> eyes` 设置朝向），新增特效不影响数值；装置受击时播放 `crit`/`damage_indicator`/`explosion` 粒子与低音量 `entity.generic.hurt`（音量 0.3，pitch 0.8）音效。

## 僵尸配置（`sunward.zcfg.* board`）

| 类型 | 名称 | 外观/召唤 | 造价 `cost.i` | 生命 `hp.i` | 速度 `spd.i`（1/1000 格每 tick；50=1.0 格/秒） | 单次伤害 `dmg.i`（常规/精英冷却 22 tick，投掷 44 tick；Boss 18 tick） | 特殊逻辑 |
|---:|---|---|---:|---:|---:|---:|---|
| 1 | 普通 | `zombie`（无装备） | 13 | 33 | 150（3.0） | 6 | — |
| 2 | 快速 | `husk` | 17 | 19 | 240（4.8） | 5 | — |
| 3 | 装甲 | `zombie` + 铁甲全套 + 盾牌 | 30 | 93 | 100（2.0） | 7 | `zombie/take_damage`：受到伤害 ×7/10 向上取整 |
| 4 | 自爆 | `zombie` + 头顶 TNT 方块 | 51 | 22 | 160（3.2） | 19 | `explode_core` / `explode_device`：接触核心/装置时 19 伤害（取 `zcfg.dmg.4`）后消失（不奖防守方） |
| 5 | 投掷 | `skeleton`（主手雪球） | 26 | 27 | 120（2.4） | 6 | 远程攻击（装置 16 格 / 核心 16 格），`cd` 间隔 44 tick（2.2 秒） |
| 6 | 治疗/召唤 | `witch`（主手恶魂之泪） | 34 | 37 | 120（2.4） | 5 | `healer_tick`：每 40 tick 治疗 6 格内最多 10 只僵尸 +2；每 4 次（160 tick）`spawn_mini` |
| 7 | 破障 | `vindicator`（主手铁斧） | 26 | 51 | 120（2.4） | 6（对装置 ×2=12） | `at_device`：`dmg ×=2` |
| 8 | 分裂 | `zombie` + 头顶 `slime_block` | 30 | 43 | 150（3.0） | 6 | `death`：死亡时 `spawn_mini` 两次生成 2 只小僵尸 |
| 9 | 小僵尸 | `zombie`（`scale:0.55`） | — | 10 | 180（3.6） | 5 | 由分裂/召唤生成，继承父路线与路点 |
| 10 | 小Boss | `zombie` + 钻石甲/剑/盾（`scale:1.35`） | 120 | 200 | 120（2.4） | 9 | `boss_tick`：每 115 tick（5.75 秒）震地，对 7 格内装置造成 4 伤害（`boss_quake_small`） |
| 11 | 大Boss | `zombie` + 下界合金甲/剑（`scale:1.7`，`Glowing:1b`） | 280 | 500 | 90（1.8） | 15 | `boss_tick`：每 115 tick（5.75 秒）震地，对 9 格内装置造成 8 伤害并自回血 10（`boss_quake_big`） |
| 12 | 护盾僵尸 | `drowned` + 盾牌 | 43 | 33 | 140（2.8） | 6 | `shield_tick`：初始护盾 20，每 5 秒恢复 10（上限 20）；`take_damage` 护盾先吸收 |
| 13 | 召唤僵尸 | `evoker` + 恶魂之泪 | 47 | 43 | 110（2.2） | 5 | `summoner_tick`：每 8 秒 `spawn_normal` 召唤普通僵尸 |
| 14 | 冲锋僵尸 | `zombie` + 皮革靴 | 39 | 37 | 130（2.6） | 6 | `charge_tick`：每 8 秒 `data.sunward.zboost=60`（移动速度 ×1.5） |
| 15 | 刺客僵尸 | `stray` + 铁剑（`scale:0.9`） | 51 | 22 | 280（5.6） | 9 | 无视沿途装置（`zombie/tick` 跳过装置目标），直奔核心 |
| 16 | 腐蚀精英 | `bogged`（`scale:1.15`） | 73 | 96 | 120（2.4） | 7 | `corrupt_tick`：每 115 tick（5.75 秒）对 6 格内装置造成 4 伤害 |
| 17 | 死亡爆破精英 | `wither_skeleton` + 石剑（`scale:1.2`） | 77 | 84 | 110（2.2） | 7 | `explode_death`：死亡时对 5 格内装置造成 14 伤害 |
| 18 | 牧师精英 | `zombie_villager` + 恶魂之泪（`scale:1.15`） | 85 | 108 | 100（2.0） | 6 | `priest_tick`：每 115 tick（5.75 秒）给 6 格内最多 10 只僵尸 +8 护盾（上限 20） |
| 19 | 重生精英 | `zombie` + 全套金甲（`scale:1.3`） | 90 | 119 | 100（2.0） | 7 | `death`→`revive`：首次死亡以 50% 最大生命复活（首次不奖励） |
| 20 | 巨像（新小Boss） | `iron_golem`（`Glowing:1b`） | 180 | 350 | 90（1.8） | 12 | `boss_tick`→`boss_quake_giant`（115 tick）：9 格内装置 6 伤害，每 2 次召唤 1 小僵尸 |
| 21 | 天灾巨兽（新大Boss） | `ravager`（`Glowing:1b`） | 420 | 800 | 70（1.4） | 20 | `boss_tick`→`boss_quake_disaster`（115 tick）：10 格内装置 12 伤害+自回血 15，每 2 次召唤 2 小僵尸 |

- 说明：8 种常规僵尸、小僵尸、2 种旧 Boss 与 10 种新怪物（12..21）均由 `zombie/summon_type.mcfunction` 按 `#sunward.sp.type temp` 召唤不同怪物/装备实现外观区分（均带 `sunward.zombie`、`sunward.new` 标签，共享 `NoGravity:1b, Silent:1b, CustomNameVisible:1b, Invulnerable:1b, PersistenceRequired:1b, CanPickUpLoot:0b, DeathLootTable:"minecraft:empty"` 与 `movement_speed/follow_range=0` 属性）；装备仅作视觉区分，`drop_chances` 全为 0。自爆僵尸改用 `zombie` + 头顶 TNT，避免苦力怕靠近玩家时触发原版自爆；分裂僵尸改用 `zombie` + 头顶 `slime_block`，避免原版史莱姆死亡分裂残留；`cleanup/world` 与 `second_playing` 额外局部清理场地内残留 `slime`/`magma_cube`。击杀奖励：普通/快速/小僵尸 +11，装甲/自爆/投掷/治疗召唤/破障/分裂与护盾/召唤/冲锋/刺客 +22，精英 16..19 +39，旧小Boss +44，巨像 +66，旧大Boss +88，天灾巨兽 +132 阳光（`zombie/death`）。
- 攻击特效：`at_core`/`at_device` 对投掷僵尸使用 `fx/beam_throw`，其余使用 `fx/beam_melee`，并附 `damage_indicator`/`sweep_attack`/音效；`explode_core`/`explode_device` 附 `explosion`/`large_smoke`/`flame`；`heal_one` 附 `heart`；`spawn` 附 `smoke`/`large_smoke`/`poof`；僵尸受击（实际扣血）播放 `crit`/`damage_indicator` 粒子，非致命时播放低音量 `entity.generic.hurt`（音量 0.25，pitch 1.2）。
- 僵尸随身数据（实体 NBT，路径 `data.sunward.<字段>`，全部 int）：`ztype`、`zroute`、`zwp`（当前目标路点索引）、`zspd`（当前速度）、`zslow`（减速剩余 tick）、`cd`（攻击冷却；常规/精英普攻 22、投掷 44、Boss 18）、`zspec`（治疗 40 tick；精英/Boss 技能计时 115 tick）、`zspec2`（召唤计数）、`hp` / `maxhp`、`tx/ty/tz`（目标点坐标 ×1000）。
- 头顶血量：所有 zombie 载体 `CustomNameVisible:1b`；`zombie/refresh_name` 将 `data.sunward.hp` / `data.sunward.maxhp` 写入 `storage sunward:tmp zombie_name` 并调用宏 `macro/zombie_name` 设置 `CustomName` 为 `❤ hp/maxhp`（红色粗体），在 `spawn`、`spawn_mini`、`take_damage`、`heal_one` 时刷新。
- 上限：`sunward.cfg.maxzombies board` 默认 40（包含小僵尸与 Boss），设置牌 `sign/maxzombies` 循环 40/60/80/100/120（非法值回落 40）；`sunward.zcount board` 合理增减。

## 回合与结算状态

| 计分项 | 含义 |
|---|---|
| `sunward.state state` | 0 空闲 / 1 加载 / 2 准备 / 3 战斗 / 4 失败提示过渡（5 秒，单位/倒计时/HUD 暂停，sunward 全员原地旁观） / 100 结算展示 |
| `sunward.round board` | 当前轮次 1/2（0 空闲） |
| `sunward.time board` | 当前阶段剩余秒数（准备默认 15；战斗默认 `sunward.limit`） |
| `sunward.limit board` | 每轮战斗时长设置（180/240/300/360/420/480，默认 240） |
| `sunward.basehp board` | 核心血量设置（20/30/40/50/60/70/80，默认 30） |
| `sunward.cfg.prep board` | 准备秒数设置（5/10/15/20/30，默认 15，设置牌 `sign/prep`，非法值回落 15） |
| `sunward.cfg.start board` | 每轮初始资源（双方共用；默认 50，设置牌循环 25/50/75/100/125/150，非法值回落 50） |
| `sunward.cfg.income board` | 被动收入（双方均为 +N/秒；默认 5，设置牌循环 5/10/15/20/25/30，告示牌第二行简写为 `守+N 攻+N`，非法值回落 5） |
| `sunward.cfg.maxzombies board` | 同屏怪物总上限（含小僵尸/Boss；默认 40，设置牌循环 40/60/80/100/120，非法值回落 40） |
| `sunward.r1.defhp` / `sunward.r2.defhp board` | 第 1 轮（红防守）/第 2 轮（蓝防守）结束时的核心剩余血量 |
| `sunward.r1.dmg` / `sunward.r2.dmg board` | 第 1 轮蓝队 / 第 2 轮红队进攻对核心造成的累计伤害 |
| `sunward.r1.break` / `sunward.r2.break board` | 本轮核心被击破所用秒数（未击破为 0） |
| `sunward.winner board` | 结算结果：0 平局 / 1 红队 / 2 蓝队 |
| `sunward.atk.acc board` | 对核心累计伤害对 5 取模的余数（用于每 5 伤害 +3 腐化能量） |
| `sunward.atk.devacc board` | 对装置累计伤害余数（用于每 10 伤害 +3 腐化能量） |
| `sunward.def.acc board` | 防守方伤害转化阳光累计余数（每 5 伤害 +1 阳光，每轮清零） |
| `sunward.zcount board` | 当前僵尸/Boss 数量 |

- HUD（`game/hud`）：BossBar `minecraft:sunward` 每秒设置 max/value/players，标题显示“第 x/2 轮 · ⏱剩余秒 · 核心 hp/max · ☀防守 sun · ☠进攻 corrupt”；`style` 为 `notched_10`；颜色按 `hp×10` 与 `max×3 / max×6` 比较变为红/黄/绿。`over/over`、`over/tp`、`cleanup/players` 使用 `bossbar set minecraft:sunward players` 清空显示玩家；`sunward/tick` 每 tick（准备/战斗阶段）与 `game/hud` 每秒用 `@a[team=sunward,gamemode=adventure]` 刷新当前可见参与者列表，中途离场/掉线玩家会自动移出，避免结束后或离场后残留。

- 提前结束（`game/check_teams`，`tick` 在准备/战斗阶段每 tick 调用）：任一队无 `@a[team=sunward,tag=sunward.red]` 或 `@a[team=sunward,tag=sunward.blue]` 即调用 `over/over`；`over/over` 判定仅剩红队→`winner=1`、仅剩蓝队→`winner=2`，双方都在/都无人时按常规 `game/decide_winner`。仍走 `over/over` 完整流程（派对 `win_score` 得分、`over/tp` 5 秒后 `next_game_trigger` 返回/进入下一局、清理与重入），保持小游戏派对兼容。
- 掉落物清理：`second_playing` 与 `cleanup/world` 仅清理场地盒 `x=-677,y=-49,z=31,dx=58,dy=30,dz=110`、等候大厅 `x=-646,y=-42,z=14,distance=..12`、以及参与者 `distance=..8` 内的 `type=item`，不做全局 `kill @e[type=item]`。
- 结算判定 `game/decide_winner`：① `r1.defhp` vs `r2.defhp`（高者胜）→ ② 双方均破核（`r1.defhp` 与 `r2.defhp` 均为 0）直接比 `r2.break` vs `r1.break`（更短者胜，用时相同直接平局）→ ③ 双方都未破核且血量相同时比 `r2.dmg` vs `r1.dmg`（高者胜）→ ④ 其余平局。函数写入 `sunward.reason`（1=剩余血量更高 2=均破核用时更短 3=未破核同血量比伤害 0=平局），提前结束由 `over/over` 写 `4`（对方全员离场），结算播报按 `winner`+`reason` 显示具体胜因文案。
- 派对积分（`over/over`）：红胜→红队成员 `win_score {score:2}`；蓝胜→蓝队成员 `{score:2}`；平局→双方成员各 `{score:1}`（`win_score` 仅对带 `play.total` 的派对玩家生效）。文档规则与代码一致。
- 防重入：`round/end` 要求 `state=3`，进入后置 `state=4` 并 `schedule function minecraft:sunward/round/after_end 5s replace`；`round/after_end` 要求 `state=4` 后按轮次进入 `round/next`（第 1 轮）或 `over/over`（第 2 轮）；`over/over` 若已是 `state=100` 直接返回；`reset`/`try_reset`/`abort`/`over/over`/`over/tp`/`debug/reset` 清理过渡 `schedule`；`over/tp` 要求 `state=100`。
- 失败提示（`round/end`）：按本轮核心血量是否归零分支——核心被击破（`#sunward.hp temp=0`）红色标题「核心被击破！」+ 聊天播报轮次/防守队伍 + `minecraft:block.beacon.deactivate` 与 `minecraft:block.anvil.destroy`；时间耗尽（`#sunward.hp temp=1..`）黄色标题「时间耗尽！」+ 剩余核心血副标题 + `minecraft:block.bell.use`；同时 `gamemode spectator @a[team=sunward]`，保留本轮结算播报，5 秒等待期间不清场（由后续 `round/begin`/`over/over` 的 `cleanup/world` 清理）。

## 队伍与实体标签

- 单一 MC 队伍 `sunward`（`dev/temp/sunward_team.mcfunction` 创建）；玩家阵营标签：`sunward.red`、`sunward.blue`；每轮身份标签：`sunward.def`、`sunward.atk`；参与者：`sunward` 队伍中的玩家（`@a[team=sunward]`；僵尸也在 `sunward` 队伍中，但 `@a` 只选择玩家，不构成干扰）。
- 临时玩家标签：`sunward.clicker`（每次交互解析后清理；`cleartags` 兜底清理）。
- 僵尸：`sunward.zombie`；路线 2 分支：`sunward.br.e` / `sunward.br.w`；临时选择：`sunward.z.hit`、`sunward.z.tgt`。
- 塔位/装置/展示/核心：`sunward.site`、`sunward.device`、`sunward.device.disp`、`sunward.device.txt`、`sunward.core`、`sunward.core.disp`、`sunward.core.txt`、`sunward.zone`；临时：`sunward.dev.sel`、`sunward.damaged`。
- 清理：`round/begin`、`round/end`、`over/over`、`over/tp`、`abort`、`debug/reset` 调用 `cleanup/world`；`cleanup/world` / `second_playing` 额外局部清理场地内残留 `slime`/`magma_cube`；`over/tp`/`cleanup/players` 清空玩家物品/标签/计分/效果/胸甲；`player:cleartags` 仅兜底清理本游戏玩家标签、计分与经验（不再调用任何游戏流程函数），中途离场/掉线的对局状态由 `tick`、`game/check_teams` 与结束后 `cleanup/players` 自行修复。
- 僵尸状态数据（实体 NBT，路径 `data.sunward.<字段>`）：`zvuln`（易伤 %）、`zvulnt`（易伤剩余 tick）、`zstun`（眩晕剩余 tick）、`zshield`（护盾值）、`zboost`（冲锋剩余 tick）、`zrevive`（重生精英是否已复活）。

## 玩家物品（`items/give_def` / `items/give_atk`）

| 槽位 | 防守方选择物品（`paper` + 原版通道 `item_model` + `custom_model_data`） | 进攻方选择物品（`paper` + 原版通道 `item_model` + `custom_model_data`） |
|---|---|---|
| hotbar.0 | 产能装置（`item_model="minecraft:sunflower"` + `custom_model_data={floats:[1f]}`，指向 `selector_dev_1`，`sunward_sel=1`） | 普通僵尸（`item_model="minecraft:zombie_spawn_egg"` + `custom_model_data={floats:[1f]}`，指向 `selector_zombie_1`，`sunward_sel=101`） |
| hotbar.1 | 单体射手（`selector_dev_2`，`sel=2`） | 快速僵尸（`selector_zombie_2`，`sel=102`） |
| hotbar.2 | 寒冰减速（`selector_dev_3`，`sel=3`） | 装甲僵尸（`selector_zombie_3`，`sel=103`） |
| hotbar.3 | 屏障（`selector_dev_4`，`sel=4`） | 自爆僵尸（`selector_zombie_4`，`sel=104`） |
| hotbar.4 | 地雷爆破（`selector_dev_5`，`sel=5`） | 投掷僵尸（`selector_zombie_5`，`sel=105`） |
| hotbar.5 | 修复装置（`selector_dev_6`，`sel=6`） | 治疗召唤僵尸（`selector_zombie_6`，`sel=106`） |
| hotbar.6 | 穿透射手（`selector_dev_7`，`sel=7`） | 破障僵尸（`selector_zombie_7`，`sel=107`） |
| hotbar.7 | 范围溅射（`selector_dev_8`，`sel=8`） | 分裂僵尸（`selector_zombie_8`，`sel=108`） |
| 背包/快捷栏 | 拆除铲（`paper` + `item_model="minecraft:iron_shovel"`，`custom_data.sunward_shovel=1`；仅防守方） | 小Boss召唤物（`selector_zombie_9`，`sel=109`）、大Boss召唤物（`selector_zombie_10`，`sel=110`） |

所有物品均用 `/give` 自动放入玩家物品栏（不再使用 `item replace` 固定槽位，避免换键位/挪动后覆盖），多出的 Boss 召唤物可以放在背包、玩家手动切换到快捷栏使用。物品均带 `sunward_item:1` 与 `sunward_sel`（或 `sunward_shovel:1`），`max_stack_size=1`：防守方选择物品 `1..18`（装置 1..18），进攻方选择物品 `101..120`（8 旧怪物 + 旧小/大 Boss + 新怪物 12..21）；每秒检查 `minecraft:player_inventory`（含物品栏与鼠标指针），**缺少什么就单独 give 什么**（`items/ensure_def` / `ensure_atk`），不再整套 clear+重发。物品名 `item_name` 为带样式的文本组件：名称为彩色粗体，后接深灰 ` - ` 与彩色费用（装置 `50 阳光`、僵尸 `15 腐化`），例如 `{text:"产能装置",color:"yellow",bold:true,italic:false,extra:[{text:" - ",color:"dark_gray",bold:false,italic:false},{text:"50 阳光",color:"green",bold:false,italic:false}]}`。所有代币基础物品为 `minecraft:paper`（表中 `selector_*` 仅表示 `models/item/sunward/<名称>` 模型名），通过 `item_model="minecraft:<原版物品通道>"` + `custom_model_data={floats:[N]}` 引用对应模型；资源包 `items/<原版物品>.json` 以 `range_dispatch` 按阈值映射到 sunward 模型并保留原版模型 fallback，未加载资源包时回退显示原版物品/方块模型（不再紫黑块）；不携带原版物品的右键/使用/放置逻辑。完整 57 项通道/阈值映射见 `debug/scripts/gen_sunward_assets.py` 的 `SUNWARD_CHANNEL_MODELS`。

## 交互与对话

- `interaction` 点击解析：`interact/parse` 读取 `interaction.player` UUID，`interact/match` 在 `@a[team=sunward]` 中匹配并打 `sunward.clicker`，随后 `data remove entity @s interaction`。
- 装置操作对话：`data/minecraft/dialog/sunward/device.json`（`multi_action`），动作 `trigger sunward.trigger set 1/2`；`interact/tick` 每 tick 先分派已触发的 `tower/dialog_trigger` → `dlg_upgrade`/`dlg_dismantle` → 按玩家 `sunward.sel`（塔位编号）定位装置执行 `upgrade_impl` / `remove_impl`，再重置对应玩家 `sunward.trigger` 并最后 `scoreboard players enable`（先 reset 后 enable，保证 trigger 始终可触发）。
- 潜行右键拆除：`tower/click_device` 要求主手 `weapon.mainhand` 匹配拆除铲 `custom_data.sunward_shovel=1` 或原版 `#minecraft:shovels` 才调用 `tower/sneak_remove`，否则提示“潜行拆除装置需要手持铲子”并返回；防守方物品栏自动发放拆除铲并由 `items/ensure_def` 检查补齐。

## 调试入口与宏

- 调试函数位于 `sunward/debug/*`，使用 `$` 宏参数（`round/phase/seconds/sun/corrupt/hp/lv/type/route`），与其他正式入口完全隔离。
- 宏函数：`sunward/macro/dev_text.mcfunction`（按站点编号刷新装置 `text_display`，选择器 `nbt={data:{sunward:{site:$(idx)}}}`，参数 `idx/name/color/lv/hp/maxhp`）；所有 `$` 行均含 `$(变量)`，`with storage sunward:tmp text` 提供完整参数。
