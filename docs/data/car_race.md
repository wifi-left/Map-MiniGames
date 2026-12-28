# 赛车（car_race）数值与配置

## 共享配置（`board`，在 `car_race/setup.mcfunction` 仅缺失时补默认值）

| 计分项 | 默认 | 说明 |
|---|---|---|
| `car.laps.limit` | 3 | 每局圈数（告示牌/调试循环 1/2/3/5） |
| `car.time.limit` | 240 | 每局时长秒（告示牌/调试 180/240/300/360/420/480/540/600） |
| `car.cfg.prep` | 5 | 开场旁观秒数 |
| `car.cfg.cd` | 5 | 倒计时秒数 |
| `car.cfg.max` | 1400 | 最高速度（0.001 格/刻，HUD 约 50 km/h） |
| `car.cfg.acc` | 88 | 平方衰减加速度基础值（`acc * (剩余/上限)^2`，至少 1；约 8 秒显示 48） |
| `car.cfg.brake` | 32 | S 刹车减速度 |
| `car.cfg.rev` | 400 | 倒车最高速度 |
| `car.cfg.turn` | 6 | 低速时每 tick 转向角度 |
| `car.cfg.turn.min` | 3 | 满速时最小转向角度（速度越高转向越困难，线性递减） |
| `car.cfg.drag` | 8 | 无输入滑行减速 |
| `car.cfg.hand` | 100 | 手刹每 tick 减速度（减到/越过 0 则停在 0） |
| `car.cfg.overcap` | 4 | 超过当前速度上限后每 tick 回落幅度（离开加速带缓慢滑落） |
| `car.cfg.boost` | 100 | 冲刺加速持续 tick（5 秒） |
| `car.cfg.shield` | 160 | 护盾持续 tick（8 秒） |
| `car.cfg.slow.trap` | 60 | 陷阱减速 tick（3 秒，×0.5） |
| `car.cfg.slow.bullet` | 40 | 追踪弹减速 tick（2 秒，×0.6） |
| `car.cfg.slow.smoke` | 80 | 烟雾减速 tick（4 秒，×0.5） |
| `car.cfg.point.cd` | 300 | 道具点冷却 tick（15 秒） |
| `car.cfg.bullet.life` | 100 | 追踪弹存活 tick |
| `car.cfg.smoke.rad` | 8 | 烟雾半径（实现中直接用 8） |

## 机关倍率

- 加速带 `light_blue_wool`：速度上限 ×1.5（`150 / 100`）。
- 减速带 `black_wool`：速度上限 ×0.6（`60 / 100`）。
- 冲刺加速：速度上限与加速度 ×1.35（`135 / 100`）。
- 陷阱/烟雾减速 50%（`50 / 100`）；追踪弹减速 40%（`60 / 100`）。
- 复活点：检查点 1 `684 -58 -89 -90 0`；检查点 2 `563 -58 -143 0 0`；起点 `642.0 -58 -108.0 0 0`。

## 持久完赛计数

- `car.finish.count board`（假名计分项）：本局已完赛人数；每次完赛 `+1`，`reset_board`/`race_start` 归零。
- 所有名次/缩时/结算逻辑统一读取该计数，不扫描在线 `tag=car.finish`：已完赛玩家掉线保留名次不补位；未完赛玩家掉线不占名次。
- 收尾判定（`step/shrink_check`）实时统计 `car.unfinished board`（`team=car.play,gamemode=adventure,tag=!car.finish`）：
  - 未完成人数为 0 → 立即 `over/over` 结算；
  - 已完成 3 人（`car.finish.count >= 3`）或只剩 1 人未完成（`car.unfinished == 1`）且剩余 >30 秒 → 缩短为 30 秒。
- 结算时未完赛玩家名次从 `car.finish.count + 1` 开始分配。
- 离场/掉线：`/trigger hub` 时大厅切换队伍并清物品/效果，`player:cleartags` 兜底清 `car.*` 标签/计分/进度；掉线者下一 tick 起不在 `@a` 中。`tick` 每 tick 在预备/倒计时/比赛阶段清理无 `@a[team=car.play,gamemode=adventure]` 乘坐的 `car.vehicle` 与失去载具的 `car.visual`；状态 2..3 无在线 `team=car.play` 或状态 4 无冒险参赛者时立即提前结算。

## 玩家计分项

| 计分项 | 用途 |
|---|---|
| `car.speed` | 玩家当前速度（0.001 格/刻） |
| `car.cp` | 当前检查点进度：0 未过、1 已过检查点1、2 已过检查点2 |
| `car.finish` | 完赛名次（0 = 未完赛；完赛时由 `car.finish.count board` 写入） |
| `car.rank` | 实时/最终名次；结算时临时存进度值 |
| `car.boost` | 冲刺剩余 tick |
| `car.shield` | 护盾剩余 tick |
| `car.slow` | 减速剩余 tick（配合 `car.slow.50` / `car.slow.40` 标签） |
| `car.uid` | UUID[0] 标识，用于陷阱/追踪弹/烟雾排除自身 |
| `car.pt` | 实体计时：道具点冷却、追踪弹存活 |
| `number` | 公共计分板：玩家已完成圈数 |

## 道具点（22 个）

展示点坐标 = spec 给定坐标的方块中心（`x+0.5, y+0.6, z+0.5`），展示实体 `item_display`（`minecraft:chest`）；拾取半径 2.0；拾取后隐藏 300 tick 后恢复。

- 领先判定：`名次 * 2 <= car.race.players`。
- 领先权重：冲刺 15 / 护盾 25 / 陷阱 25 / 追踪 15 / 烟雾 20。
- 落后权重：冲刺 30 / 护盾 10 / 陷阱 15 / 追踪 25 / 烟雾 20。
- 同一圈同一条道具带只允许领取一次（玩家标签 `car.band.1..5` 记录；每完成一圈在 `lap/complete` 清空重来）。

## 台阶/碰撞规则

- 探测前方 0.8 格，脚底上方 0.1 格为 A、再上一格为 B。
- 仅允许 0.5 格高差：平地→半砖、半砖→上一级。
- 平地直接上一格高方块（1.0 高差）一律禁止；A 为整格实心即阻挡；B 非空气（上方无空间）同样阻挡。
