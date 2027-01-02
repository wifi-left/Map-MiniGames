# 洞洞墙（hole）数值与数据结构

## 计分板（全部复用公共计分板，不新增任何计分项）

- `state`：
  - `hole.state`：0 空闲 / 1 场地加载 / 2 开局准备 / 3 对局进行中 / 100 结算展示。
  - `state` / `board` / `tick` 仅允许假名 holder 存全局状态与数据，**禁存玩家或实体数据**；计时类值使用公共 `tick`（时间计分板）。
- `board`（假名 holder）：
  - 可调配置（只补缺失，不覆盖已有设置/进行中状态）：
    - `hole.limit`：整场总时限（秒），默认 `180`；
    - `hole.cfg.prep_seconds`：开局准备倒计时秒数，默认 `5`；
    - `hole.cfg.min_players`：最少开始人数，默认 `2`（无人数上限）；
    - `hole.cfg.protect_ticks`：命中后保护刻数，默认 `30`（1.5 秒）；
    - `hole.cfg.speed0`：首轮墙速（0.01 格/秒），默认 `300`（3.0 格/秒）；旧默认 `120`/`250` 会在 `/reload` 时自动迁移为 `300`；
    - `hole.cfg.speed_step`：每轮速度增量，默认 `50`（0.5 格/秒）；旧默认 `15` 会在 `/reload` 时自动迁移为 `50`；
    - `hole.cfg.speed_max`：墙速上限，默认 `1200`（12.0 格/秒）；旧默认 `300`/`800`/`900` 会在 `/reload` 时自动迁移为 `1200`。
    - 注意：墙体每 tick 位移按 120..1200 且为 5 倍数的 217 档速度枚举展开，配置与 `debug/set_speed` 请保持在该网格上。
  - 固定坐标常量（1/400 格单位，即 z*400）：
    - `hole.cfg.wall_start`：墙起点 `z=252` → `100800`；
    - `hole.cfg.wall_end`：墙终点 `z=285` → `114000`（旧默认 `113200` 会在 `/reload` 时自动迁移为 `114000`）。
  - 运行时：
    - `hole.round`：当前轮次（第 1 轮起，每轮穿越后 +1）；
    - `hole.alive`：当前存活人数（每 tick 统计 `team=hole,gamemode=adventure` 的人数，≤1 立即结算）；
    - `hole.pcount`：本场参与者人数；
    - `hole.speed`：当前墙速（单位 0.01 格/秒；由轮次公式计算或调试设置）；
    - `hole.wall.dz`：每 tick 墙体 z 推进量（1/400 格单位 = `hole.speed / 5`，对应 24..240）；
    - `hole.wall.z`：当前墙体 z 坐标（1/400 格单位，起点 100800 → 终点 114000，用于区域判定）；
    - `hole.wall.shape`：正式流程为 `0`（程序随机生成）；调试 `force_shape` 时为预置洞形编号（1..8）供 `wall/apply_shape` 使用；
    - `hole.wall.color`：本轮墙色编号（1..16，`round/gen_shape` 每轮随机生成；由 `wall/set_color` 映射到 16 种混凝土颜色）；
    - `hole.wall.last`：旧版模板最后编号（保留供调试/状态查看，正式流程不再依赖）；
    - `hole.rank.max` / `hole.rank.tmp`：排名逐个取最高剩余生命的临时值（参考 fishing/calc/highest）；
    - `hole.pvp.on`：120 秒后 PvP 是否已开启（0/1，`second` 在 `elapsed >= 120` 时调用 `pvp_on` 仅触发一次）；
    - `hole.set.lives` / `hole.set.speed` / `hole.set.shape`：调试参数暂存；
    - `hole.temp.active` / `hole.temp.left` / `hole.temp.prev` / `hole.temp.secs`：调试临时速度开关、剩余秒数、原速度与输入秒数（`debug/temp_speed` 使用，到期 `temp_speed_end` 恢复）；
  - 45 个墙格实心标记（假名 holder）：`hole.wc.1` .. `hole.wc.45`（9×5）（`1` 实心 / `0` 洞格），每轮由 `round/gen_shape` 先 `shape/fill_solid` 全部置 1，再调用程序随机生成函数把洞格置 0；调试 `force_shape` 则用 `shape/apply_1..8` 预置模板。
- `tick`（公共时间计分板，假名 holder）：
  - `hole.phase`：准备剩余秒数；
  - `hole.time`：对局剩余秒数（初始 `hole.limit`，每秒 -1，到 0 结算；HUD 动作栏显示）；
  - `hole.elapsed`：对局已进行秒数（每秒 +1，达到 120 秒触发一次 PvP 开启）；
- `number`（玩家名 holder）：
  - 对局中：该玩家保护剩余刻（0..30，每 tick 1.. 递减；>0 时忽略撞墙/掉落扣命）；
  - 结算前（`over/over`）：用生命标签换算成剩余生命分数（`hole.life3`→3、`hole.life2`→2、`hole.life1`→1、无→0），作为排名唯一依据；
  - 返回大厅/清理时由 `cleanup/players` 与 `player:cleartags` 重置。
- `board` 程序随机生成值（假名 holder `hole.gen.*`，`reset_board` 清零）：
  - `hole.gen.roll` / `roll2`：随机掷值（1..100 / 1..100）；
  - `hole.gen.mode`：主洞模式 1 地面洞 / 2 高处 2 格高洞（起始行 2..4）/ 3 高处 3 格高洞（起始行 2..3）；
  - `hole.gen.base.r1/r2/c1/c2/w`：当前主洞行范围、列范围、宽度；
  - `hole.gen.r1/r2/c1/c2`：`gen/carve_rect` 当前挖洞矩形；
  - `hole.gen.tmp/span1/wr/wlen/side/nw/maxc/c8/c3`：翼展、顶部凸起、合法列选择等临时计算值。
- `temp`（假名 holder 临时值）：
  - `hole.tmp.sp`：速度公式计算临时值；
  - `hole.tmp.px100` / `hole.tmp.py100` / `hole.tmp.pz4` / `hole.tmp.pz100`：玩家 x/y/z 定点值（hit_check 用 pz4，fall_check 用 pz100）；
  - `hole.tmp.xmin` / `xmax` / `ymin` / `ymax`：玩家判定包围盒（真实宽 0.6、高 1.8 四周各放宽 0.1 后：宽 0.4、高 1.6、z 半宽 0.2）覆盖的墙格坐标边界；
  - `hole.tmp.ixmin` / `ixmax` / `iymin` / `iymax` / `rowspan` / `idx`：9 列墙覆盖的列/行范围、行跨度和当前墙格编号（`cell=(iy-1)*9+ix`，列号 `floor(x)+731`）；
  - `hole.tmp.c10` / `c20` / `c80` / `c100` / `c170` / `c480` / `c10000` / `c1000000`：包围盒放宽与数学取整常量（半宽 0.2、z 重叠 1.2/0.2、y 底部 +0.1/顶部 +1.7）；
  - `hole.tmp.lo` / `hole.tmp.hi`：墙与玩家 z 碰撞箱重叠区间（1/400 格）；
  - `hole.tmp.c5` / `c7` / `c54` / `c120` / `c520` / `c730` / `div5` / `mod`：常量与取模临时值；
  - `hole.dbg.valid`：调试参数校验结果。

## 存储（storage）

- `minecraft:hole` 路径 `wallcolor.color`：当前墙色名（`white`/`orange`/…/`red` 等 16 种），由 `wall/set_color` 按 `hole.wall.color` 写入，供 `wall/build` 宏拼接 `minecraft:$(color)_concrete`。
- `minecraft:hole` 路径 `hud.speed`：当前速度显示字符串（`"1.2"`、`"1.25"` … `"12.0"`，共 217 档），由 `speed/apply` 按 `hole.speed` 刷新，HUD/标题通过 `{nbt:"hud.speed",storage:"minecraft:hole",interpret:true}` 显示。

## 玩家标签

- 参与者按 MC 队伍 `team=hole` 判定（在局判定/清理/排名均使用队伍选择器，不再使用 `hole.play` 快照标签）。
- `hole.life3` / `hole.life2` / `hole.life1`：当前剩余生命（存活玩家恰好持有其中一个；初始 `life3`；命中按 3→2→1→移除 递减）。
- `hole.tobecalc` / `hole.win`：结算排名候选者与当前最高剩余生命并列者（fishing 式逐批取前 5 名）。
- `hole.out`：已被淘汰的旁观者标记（淘汰时打上，准备/清理/加入时清除，用于区分淘汰者与中途加入的旁观者）。
- `hole.hit1` / `hole.hit2` / `hole.hit3`：`hit` 内部用于枚举当前生命并判定淘汰的瞬时标签（每次命中后清空）。
- 全部登记到 `player:cleartags` 兜底清理。

## 实体数据（墙体）

- 墙格为实心时（`hole.wc.<idx> == 1`），`wall/build` 9×5 共 45 格（中央 7 列 + 左右各加宽 1 列 x=-730/-722）中实心格在 `(x, y, 252)` 召唤 `block_display`，并在墙格中心 `(x+0.5, y, 252.5)` 召唤载具盔甲架（乘客为潜影盒）：
  - `block_display`：标签 `hole.wall` / `hole.wall.disp`；`block_state:{id:"minecraft:$(color)_concrete"}`（宏变量 `color` 来自存储 `minecraft:hole` 的 `wallcolor.color`，由 `wall/set_color` 根据 `hole.wall.color` 从 16 种混凝土颜色中设置）；`brightness:{sky:15,block:15}`；`teleport_duration:1`；`Invulnerable:1b`；默认方块展示模型角落对齐，而整数坐标 summon 实际落在 x/z 中心，故使用 `transformation:{translation:[-0.5f,0f,-0.5f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}` 将方块模型对齐到墙格 `1×1×1`。
  - 载具 `armor_stand`：标签 `hole.wall` / `hole.wall.carrier`；`NoAI:1b,NoGravity:1b,Small:1b,Invisible:1b,Marker:1b,Invulnerable:1b,PersistenceRequired:1b`；作为移动载体（Marker 边界箱为 0，避免阻挡玩家）。
  - 乘客 `shulker`：标签 `hole.wall` / `hole.wall.shulker`；`NoAI:1b,NoGravity:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty"` + `active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:false}]`；提供实体碰撞/命中；不隐形需通过状态效果（潜影贝无 `Invisible` 通用 NBT），空战利品表保证清理/死亡不掉落。
- 移动：`wall/move` 按 `hole.speed` 的 217 档分支对 `@e[tag=hole.wall,tag=!hole.wall.shulker]`（即 `block_display` 展示实体 + `hole.wall.carrier` 载具盔甲架）执行 `execute as @e ... at @s run tp @s ~ ~ ~<dz>`；潜影盒作为乘客随盔甲架移动，不单独 tp；同步 `hole.wall.z += hole.wall.dz` 供区域判定。
- 清理：`wall/clear` 依次清理潜影盒、载具盔甲架、`block_display` 以及所有 `tag=hole.wall` 残留；洞格不召唤任何实体；区域判定 `hit_row` 按 `hole.wc.*` 判断实心命中（与潜影盒碰撞互为兜底）。

## 关键规则与流程

- 状态流程（`second` 每秒驱动）：
  - `state=1`：场地加载中提示；
  - `state=2`：`phase` 递减，归零 → `resetover`（恢复冒险模式、回出生点、`time=limit`、`state=3`、`round/start` 开始第 1 轮）；
  - `state=3`：`time` 递减，归零 → `over/over`；HUD 刷新；每秒刷新抗性 25 + 抗火；`elapsed` 递增，120 秒时触发一次 `pvp_on`（`team modify hole friendlyFire true` + 标题/提示），120 秒前保持 `friendlyFire false`；因全场抗性 25，PvP 只有击退；不提供跳跃提升/跳跃靴子；
  - `state=100`：结算展示。
- 每 tick 对局逻辑（`tick`，仅 `state=3`）：
  1. 保护计时 `number` 1.. 递减；
  2. `wall/move` 推进墙体实体与 `hole.wall.z`；若 `hole.wall.z >= hole.cfg.wall_end` 立即 `round/start` 进入下一轮并结束本 tick；
  3. 对每名存活参与者执行 `hit_check`（区域判定）：若保护中跳过；用玩家真实包围盒做数学重叠判定——z 方向检查 `wall.z ∈ (pz-1.3, pz+0.3)`；判定在真实包围盒基础上四周各放宽 0.1 格：z 方向 `wall.z ∈ (pz-1.2, pz+0.2)`；x 方向按 `floor(x-0.2)..floor(x+0.2)` 覆盖最多 2 列（列号 `floor(x)+731` 夹到 1..9）；y 方向按 `floor(y+0.1)..floor(y+1.7)` 覆盖最多 2 行（行号 `floor(y)+54` 夹到 1..5）；逐行逐列经 `check_row` / `hit_row` 检查所有与玩家包围盒重叠的墙格，任一 `hole.wc.*` 为实心即命中并调用 `hit`（负数向下取整用“×100 后加 1000000 整除 100 再减 10000”的数学方法实现）；
  4. 掉落判定（`fall_check` 数学判定）：平台宽 0.6 允许中心外探 0.3，中心 ×100 向下取整须在 `x -72930..-72170`、`z 27570..28330`、`y >= -5300`；超出即调用 `hit`（合法站在边缘方块上不误判；边缘站位由 9 列加宽墙命中）；
  5. 统计 `hole.alive`，≤1 立即 `over/over`。
- 扣命（`hit`）：保护中/非存活/非 `state=3` 直接返回；按 `life3→life2→life1→淘汰` 递减；仍有生命 → `number = protect_ticks`、传送回 `(-726,-53,279)`、播放受击音效与动作栏提示；0 命 → `eliminate` 清空生命标签、转旁观、回旁观位置、提示淘汰（不扣原版血量，不伤害其他玩家）。
- 轮次与速度：`round/start` 轮次 +1 → `round/begin`：
  - `round/gen_shape`：`fill_solid` 后程序随机拼接生成洞形：40% 地面主洞（行 1..2~3，偏重 2，宽 1~2）/35% 高处 2 格高洞（起始行 2..4 随机，宽 1~2）/25% 高处 3 格高洞（起始行 2..3 随机，宽 1~2），随后 35% 翼展 `gen/wing`（长 1~2）、35% 顶部凸起 `gen/top`（仅 2 格高洞加至 3 格高且不超 5 行）、20% 第二洞 `gen/second`（地面宽 1~2、高处宽 1，高 2 格或 3 格）；`gen/carve_rect` 按 `hole.gen.r1..r2/c1..c2` 把对应 `hole.wc.*` 置 0；`gen/pick_col` 在中央 7 列（9 列墙的列2..8）内随机选合法列，两侧加宽列1/9恒实心；`gen/wing` 夹到2..8；高处洞允许 2 格或 3 格高（配合玩家高度平台），全墙最高 3 格；
  - `round/set_speed`：`speed = min(speed0 + (round-1)*speed_step, speed_max)`；
  - `speed/apply`：`hole.wall.dz = speed / 5`（1/400 格每 tick）并刷新存储速度字符串；
  - `wall/build_current`：清除旧墙体、`hole.wall.z = wall_start`、`build`（按当前 `hole.wc.*` 重建展示实体；自动轮次的洞形由 `gen_shape` 设置，调试 `force_shape` 会先 `fill_solid` + `wall/apply_shape`）；
  - 发送标题（第 N 轮 + 速度）与音效。
- 结算（`over/over`）：`state=100`；清理墙体/掉落物；参与者转旁观；把生命标签换算为 `number` 分数；`rank/highest` 逐批取最高剩余生命并列者，输出第 1~5 名并对 `hole.win` 调用 `minecraft:small_games/total/win_score {score:5/4/3/2/1}`（同命并列同名次，仅带 `play.total` 的派对玩家生效）；5 秒后 `over/tp` 复原状态、移除 forceload、派对触发下一局、清理玩家、非派对玩家回等候大厅。

## 玩家可见数值

- 初始生命 3 条，每人 3 命；0 命淘汰旁观；对局中不提供跳跃提升或跳跃靴子（高处洞口由高度平台到达）。
- 命中去重保护 1.5 秒（30 刻）。
- 墙移动速度初始 3.0 格/秒，每轮 +0.5，上限 12.0；墙从 z=252 到 z=285 共 33 格（含平台 7 格）。
- 总时限 180 秒兜底；剩 1 人立即获胜；超时按剩余生命排名、同命并列。
- 派对积分前 5 名依次 `+5/+4/+3/+2/+1`（并列同名次）。
