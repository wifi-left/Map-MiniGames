# 抢尾巴（tail_tag）数值与数据结构

## 计分板（全部复用公共计分项，零新增）

- `state`：
  - `tail_tag.state`：0 空闲 / 1 加载 / 2 准备 / 3..99 对局中 / 100 结算展示。
  - 玩家名 holder：玩家颜色（1..16，仅本游戏对局中有效；粒子尾迹按它取色）。
- `board`：
  - 假名 `tail_tag.limit`：每局时长（秒），默认 120，告示牌循环 60/90/120/180。
  - 假名 `tail_tag.time`：对局剩余秒数。
  - 假名 `tail_tag.phase`：准备倒计时秒数。
  - 假名 `tail_tag.pcount`：本场参与者人数。
  - 假名 `tail_tag.next_color`：颜色分配游标（1..16）。
  - 假名 `tail_tag.cfg.prep_seconds`：准备倒计时，默认 5。
  - 假名 `tail_tag.cfg.prot_ticks`：被抢保护期，默认 40 刻（2 秒）。
  - 假名 `tail_tag.max` / `tail_tag.tmp`：排名逐个取最高分的临时值（参考 fishing/calc/highest）。
  - 假名 `tail_tag.disp.cur` / `tail_tag.disp.val` / `tail_tag.rank.sc` / `tail_tag.rank.better`：旧版排名临时值保留清理。
  - 假名 `tail_tag.setting.tmp` / `tail_tag.setting.valid`：设置校验临时值。
  - 玩家名 holder `tail_tag board`：保护期剩余刻（`tail_tag.prot` 期间有效，每 tick 递减到 0 结束保护）。
- `number`：
  - 玩家名 holder：持有尾巴累计秒数（个人得分/排名唯一依据；每秒 +1，无尾不加分）。

## 玩家标签

- 参与者按 MC 队伍 `team=tail_tag` 判定（结算排名与清理均使用队伍选择器，不再使用 `tail_tag.play` 快照标签）。
- `tail_tag.has`：当前持有尾巴。
- `tail_tag.prot`：处于 2 秒保护期（不可被再次抢夺）。
- `tail_tag.hit.atk`：本 tick 攻击者已命中玩家（进度标记）。
- `tail_tag.hit.vic`：本 tick 受害者当前持尾且未保护（进度标记）。
- `tail_tag.hit.choose`：本 tick 已选中的被抢者。
- `tail_tag.tmp.atk`：攻击结算时临时排除自身。
- `tail_tag.tobecalc`：尚未结算排名的候选者。
- `tail_tag.win`：本轮取出的最高分并列者（结算后发放积分并移除候选）。
- `tail_tag.rank.cur` / `tail_tag.disp.done` / `tail_tag.disp.pick`：旧版排名临时标签（保留清理，防止旧存档残留）。

## 进度

- `tail_tag/hit_atk`（`player_hurt_entity`，攻击者属于 `team=tail_tag`，`dealt.min=1.0`，排除 `force_damage`）→ `tail_tag/adv/hit_atk`
- `tail_tag/hit_vic`（`entity_hurt_player`，伤害来源为 `team=tail_tag` 的玩家，排除 `force_damage`）→ `tail_tag/adv/hit_vic`

进度在每次触发后立即 `advancement revoke`；`hit_vic` 函数内再检查受害者持尾且未保护。

## 玩法关键规则

- 开局：所有 `team=tail_tag` 玩家获得 `tail_tag.has`，颜色 1..16 循环，`number = 0`。
- 抢夺：攻击者命中持尾且未保护的受害者 → 受害者移除 `tail_tag.has`、加 `tail_tag.prot`、`@s board = 40`；攻击者若无尾则加 `tail_tag.has`（已有尾保持 1 条）。尾巴总数可减少，但场上由 `tick` 兜底至少保留 1 条；唯一持尾者离场/掉线后，`ensure_one` 仅从在线 `@a[team=tail_tag,gamemode=adventure]` 中随机补 1 条；全部离场/掉线（含准备阶段）由 `tick`/`resetover` 自动提前结算。
- 保护：`tick` 每 tick 对 `tail_tag.prot` 玩家 `@s board -1`，到 0 移除保护并重置 `board = 0`。
- 计分：`second` 每秒对 `tag=tail_tag.has,gamemode=adventure` 的参与者 `number +1`；先计分再扣时间，因此 120 秒正好累计 120 次。
- 结算：参考 `fishing/calc/highest` 与 `fishing/over/timeout`。全体参与者打 `tail_tag.tobecalc`，`rank/highest` 逐轮找出尚未结算者中的最高分并列者并打 `tail_tag.win`，`over/over` 依次输出第 1~5 名排名行、对 `tail_tag.win` 调用 `win_score` 5/4/3/2/1（是否 `play.total` 由 `win_score` 内部判断，非派对且开启调试模式时会输出 `[调试] 能获得 N 积分`），并把本轮 `win` 从 `tobecalc` 移除后继续下一名。
- 抗性：`second` 每秒对 `team=tail_tag` 执行 `effect give ... resistance 2 25 true`；本游戏不使用 `force_damage` 伤害玩家。
- 友伤：`join`/结算/清理保持 `friendlyFire false`；`resetover` 开始对局时临时设 `true` 以便同队互击触发进度，`over/over` 立即恢复 `false`。

## 坐标

- 等候大厅：`27 32 -314 -90 0`
- 玩家出生：`spreadplayers 27 -314 0 20 under 25 false @s`，`rotate @s facing 27 8 -314`
- 旁观位置：`27 28 -314 0 90`
- 场地边界/forceload：`x 1..53、y 6..30、z -340..-288` / `forceload add 1 -340 53 -288`
