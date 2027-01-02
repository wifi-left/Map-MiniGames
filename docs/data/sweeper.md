# 方块扫雷（sweeper）数据

> 正确性与免责声明：[docs/DISCLAIMER.md](../DISCLAIMER.md)

> 数据文件：`docs/data/sweeper.md`（对应玩法文档：`docs/games/sweeper.md`）
> 更新时间：2026-12-18

## 一、场地坐标（overworld）

| 项目 | 坐标 / 值 |
|---|---|
| 等候大厅出生点 | `/tp @s -452 -45 288 0 0` |
| 上场/旁观位置 | `/tp @s -452 -61 275 0 0`；当前轮上场玩家冒险模式，非当前轮/旁观者 `spectator` 同位置观看 |
| 雷区棋盘 | 水平地面 x `-459..-445`、z `281..295`、y=`-62`（15×15 = 225 格）；第一选取点 `(-459, -62, 281)`，第二选取点 `(-445, -62, 295)` |
| 棋盘地面方块 | `pale_oak_log`（玩家可站在棋盘上） |
| 小盘面布局 | 5×5 与 9×9 居中于 15×15 棋盘中央格 `(-452, -62, 288)` |
| 重置命令基准 | 先把整个 15×15 区域 `fill -459 -62 281 -445 -62 295 air` 清空，再按当前档位仅把对应棋盘区域填回 `pale_oak_log`：小 5×5 `-454 -62 286 ~ -450 -62 290`；中 9×9 `-456 -62 284 ~ -448 -62 292`；大 15×15 `-459 -62 281 ~ -445 -62 295` |
| 告示牌 | 开始牌、难度档位牌、每人回合数牌均由用户手动摆放、不固定坐标；设置牌函数以执行位置 `~ ~ ~` 就地刷新当前告示牌文本 |

告示牌点击命令：

- 开始告示牌：`/function sweeper/trystart`
- 难度档位告示牌：`/function sweeper/sign/difficulty`
- 每人回合数告示牌：`/function sweeper/sign/rounds`

## 二、格子外观与展示

| 状态 | 方块 | 展示 |
|---|---|---|
| 隐藏格 | `pale_oak_log` | 无数字 |
| 已揭开数字格（周围 8 格雷数 1-8） | 对应数字颜色混凝土：1 `light_blue_concrete`、2 `green_concrete`、3 `red_concrete`、4 `blue_concrete`、5 `yellow_concrete`、6 `cyan_concrete`、7 `white_concrete`、8 `gray_concrete` | 地面固定放大的 `text_display` 数字 |
| 已揭开 0 格（周围无雷） | `white_concrete` | 空白无数字 |
| 踩雷后全部雷格（踩中时替换） | `redstone_block` | 无数字；过渡/结算阶段可见全部雷位 |
| 标记旗（插旗） | `red_concrete` | 隐藏格 ↔ `red_concrete` 切换；取消旗恢复 `pale_oak_log` |

数字展示实体位置与样式：

- 位置：格子中心水平坐标 `(方块x + 0.5, 方块z + 0.5)` 再向 z 正向偏移 0.3（即 `z + 0.8`），垂直放在棋盘顶面（y=-61）上方 0.1，即 **`y = -60.9`**（相对每格 marker 的 `~ ~1.1 ~0.3`）。
- 所有数字统一严格绕 X 轴旋转 90°、放大为 `scale:[2.0f,2.0f,2.0f]`、`shadow:1b`、无额外位移，文本平躺于地面。
- 数字颜色：1 `aqua`、2 `green`、3 `red`、4 `blue`、5 `gold`、6 `dark_aqua`、7 `white`、8 `gray`。
- 已揭开 0 格换成 `white_concrete`；已揭开数字格地板按数字颜色换成对应颜色的混凝土（见上表）；隐藏格保持 `pale_oak_log`，旗子为 `red_concrete`，踩雷格暂时换成 `redstone_block`。
- 实体标签：`sweeper.num`；每回合重置时统一清除。

```mcfunction
/summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"1",color:"aqua"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
```

## 三、难度档位与计分

| 档位 | 尺寸 | 雷数 | 每局限时 | 默认 |
|---|---|---|---|---|
| 小（level=1） | 5×5 | 3 雷 | 60 秒 | |
| 中（level=2） | 9×9 | 10 雷 | 120 秒 | 默认档位 |
| 大（level=3） | 15×15 | 28 雷 | 240 秒 | 最大档位 |

| 项目 | 规则 / 值 |
|---|---|
| 每人回合数 | 告示牌循环 1/2/3，默认 1 |
| 每回合雷区 | 随机生成全新布局；首次揭开保证点击格及周围 3×3 无雷（首格必为 0 并扩散）；若首次揭开会直接清空全部安全格，则保留首格未揭开，需再点一次才能完成，避免开局第一下就结束；每次回合重置先把整个 15×15 区域清成 air，再按当前档位恢复对应棋盘区域的原木 |
| 揭开计分 | 每个新揭开安全格 +1 分（0 格扩散揭开的每个安全格均计分，不重复） |
| 完成奖励 | 揭开全部安全格时：剩余秒数（向上取整）÷10 向下取整，最多 9 分 |
| 踩雷 | 立即结束本回合，保留已获得分数，无完成奖励 |
| 超时 | 立即结束本回合，保留已获得分数，无完成奖励 |
| 排名 | 累计分高者靠前；同分总用时较短者靠前；仍相同并列；展示前 5 名 + 自己 |
| 回合间过渡 | 约 3 秒，展示当前轮到谁；开局随机顺序轮流上场 |
| 开局准备 | 5 秒准备倒计时（100 tick） |
| 结算展示 | 5 秒后返回等候大厅 / 触发小游戏派对下一局 |

## 四、操作物品与交互

- 冒险模式下发两件**刷怪蛋**操作物品：

| 工具 | 物品 | 物品名 | `entity_data` marker 标签 | `can_place_on` |
|---|---|---|---|---|
| 揭开工具 | `minecraft:allay_spawn_egg` | `§a揭开工具` | `sweeper.op.reveal` | `pale_oak_log` |
| 标记工具 | `minecraft:mooshroom_spawn_egg` | `§c标记工具` | `sweeper.op.flag` | `pale_oak_log`、`red_concrete` |

- 揭开工具带 `custom_data={sweeper_tool:1}`、标记工具带 `custom_data={sweeper_tool:2}`（用于统一清理）；两者都带 `attribute_modifiers` 将 `block_interaction_range` 增加 `20`，可从站位远距离点击任意格子。
- 刷怪蛋使用后会被消耗：`tick/play` 每 tick 对当前玩家调用 `item/ensure`，检查快捷栏 0/1 格并自动补发缺失的揭开/标记刷怪蛋（同时清除错位副本，避免重复堆积）。
- 右键棋盘格生成对应 marker 实体；tick 读取 marker 位置，按 3D 距离 `<=1.3` 选取唯一格子 marker 执行揭开/标记（顶面点击在格子上方 1 格、侧面点击在相邻格，相邻非活跃格距离约 1.414 不命中），随后清除所有交互 marker。
- 无效操作（如揭已揭开格、揭旗格、在已揭开格插旗）只提示、不扣分。
- **说明书**：开局准备阶段每位参与者获得一本《方块扫雷指南》（`written_book`，快捷栏第 9 格 `hotbar.8`，`custom_data={sweeper_guide:1}`），右键可阅读玩法/工具/外观/计分说明；发放操作工具时保留说明书，清场时由 `item/clear_all` 统一清除（`player:cleartags` 仅清理标签与计分项，物品由返回大厅清包兜底）。
- 冒险模式下玩家不可破坏方块、不可随意放置；重置时清理所有 marker、展示实体并填充棋盘为 `pale_oak_log`。
- 隐藏状态（每格）存储在格子 marker 实体标签与计分项中：`sweeper.cell`、`sweeper.mine`、`sweeper.rev`、`sweeper.flag`、`sweeper.zero`、`sweeper.exp`；周围雷数存 `sweeper.adj`。**本模块不使用 macro。**

## 五、流程与状态机

| `sweeper.state state` | 含义 |
|---|---|
| `0` | 空闲 / 等候区（等待大厅 `(-452, -45, 288)`） |
| `1` | 开局清理过渡（短暂；`forceload` 加载棋盘区域，tick 等待区块就绪后再初始化档案与首回合） |
| `2` | 开局 5 秒准备倒计时（`sweeper.cfg.prep_ticks`，默认 100 tick） |
| `3` | 回合间 3 秒过渡（`sweeper.cfg.transition_ticks`，默认 60 tick） |
| `4` | 当前玩家回合进行中（计时、揭开、标记） |
| `100` | 整场结算展示（5 秒后 `sweeper/over/tp` 清理并回大厅） |

流程要点：

1. 加入：`/function sweeper/join` 或快捷开始「单多人休闲类游戏」/ 小游戏派对随机池；加入后传送到等候大厅 `(-452, -45, 288)` 面向 `(0, 0)`，清空背包与效果。
2. 至少 1 名冒险模式玩家可点击开始牌（受现有管理员可开始校验）；若对局进行中点击开始牌，按现有约定转为旁观/提示。
3. 开局后所有人在 `(-452, -61, 275)` 面向 `(0, 0)`；5 秒准备后按随机顺序每回合仅当前玩家冒险模式操作，其余玩家旁观模式同位置观看。
4. 每回合踩雷/超时/揭开全部安全格结束（踩雷时棋盘上全部雷格换成 `redstone_block` 显示所有雷位）；回合切换前约 3 秒过渡并展示下一位，过渡阶段保留本回合结束时的棋盘画面；下一位正式开始时再清 air、按档位恢复棋盘并重新布雷；每人完成设置回合数（1/2/3）后整场结算。
5. **退出/掉线不监听、不缓存状态**：中途离场或掉线不做特殊档案处理；当前回合玩家离场/掉线时由 `tick/play` 检测并立即结束其回合并轮转下一位；`player:cleartags` 只清理普通玩家标签与计分项（不处理物品，工具/说明书由返回大厅清包兜底）；整场结束 `cleanup_all` 统一删除所有档案 marker、格子 marker、展示实体与残留状态。
6. 整场结束展示前 5 名与在线参与者自己的名次/累计分/总用时，5 秒后回等候大厅（派对模式触发下一局）。

## 六、配置键

共享计分板 `board`（`sweeper/setup` 只补默认值，不覆盖已有配置）：

| 键 | 默认值 | 说明 |
|---|---|---|
| `sweeper.level` | `2` | 当前档位 1/2/3 |
| `sweeper.rounds` | `1` | 每人回合数 1/2/3 |
| `sweeper.cfg.l1.size/mines/limit` | `5 / 3 / 60` | 小档位 |
| `sweeper.cfg.l2.size/mines/limit` | `9 / 10 / 120` | 中档位 |
| `sweeper.cfg.l3.size/mines/limit` | `15 / 28 / 240` | 大档位 |
| `sweeper.cfg.prep_ticks` | `100` | 开局准备 tick |
| `sweeper.cfg.transition_ticks` | `60` | 回合间过渡 tick |
| `sweeper.cfg.over_ticks` | `100` | 结算展示保留（默认 5 秒调度） |

## 七、队伍与清理

- 预建队伍：`sweeper`（不创建/删除队伍）。首次使用前由管理员执行一次：
  ```mcfunction
  /function dev/temp/sweeper_team
  ```
- 队伍属性：`friendlyFire false`、`collisionRule never`、颜色 `aqua`、前缀 `[G] 方块扫雷 | `。
- 玩家跨 tick 标签与计分项：`sweeper.current`、`sweeper.self`、`sweeper.idx`、`sweeper.rank`、`sweeper.total`、`sweeper.time`；参与者以 `team=sweeper` 且 `scores={sweeper.idx=0..}` 定位（不再使用 `sweeper.play` 标签）；均在 `player:cleartags` 与 `cleanup_all` 中清理；操作工具与说明书（`sweeper_tool:1/2`、`sweeper_guide:1`）由 `item/clear_all` / `item/clear_self` 清理，玩家返回大厅时由大厅清包兜底。
- 本游戏无生物计分板项；格子/档案/交互 marker 与数字 text_display 在整场结束/重置时清理。

## 八、调试入口

调试命令位于 `minecraft:sweeper/debug/*`：

| 命令 | 作用 |
|---|---|
| `sweeper/debug/status` | 查看 state、档位、雷数、倒计时、揭开数、得分、档案 |
| `sweeper/debug/reveal_here` | 强制揭开执行位置 2 格内最近的雷区格（可站在目标格或 `/execute positioned <格子中心> run`） |
| `sweeper/debug/mine_here` | 把执行位置 2 格内最近格子设为地雷并重算数字 |
| `sweeper/debug/clear_mines` | 清除全部地雷（便于用 `mine_here` 逐格指定雷位） |
| `sweeper/debug/complete_round` | 强制完成当前回合（按剩余时间结算完成奖励） |
| `sweeper/debug/reset_round` | 重置当前回合雷区与倒计时 |
| `sweeper/debug/next_player` | 强制结束当前回合并轮到下一位 |
| `sweeper/debug/force_over` | 强制整场结算 |
| `sweeper/debug/level_1` / `level_2` / `level_3` | 设置档位（下一回合生效） |
| `sweeper/debug/rounds_1` / `rounds_2` / `rounds_3` | 设置每人回合数（下一场生效） |
