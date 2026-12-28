# utils

地图公共工具数据包。被 `map_main`、各小游戏和起床战争共用，提供：区域重置、通用分队、
玩家状态清理、TNT/火焰弹爆炸模拟，以及一批命令宏小工具。

命名空间：`utils`、`player`、`cmd`、`cmdtnt`、`xp`。

> 更深入的分队设计说明另见仓库根目录 `note.md` 的「通用分队 API」一节。

---

## 目录

1. [通用约定](#通用约定)
2. [区域重置 API（`utils:reset`）](#区域重置-apiutilsreset)
3. [自动分条 forceload](#自动分条-forceload)
4. [通用分队 API（`utils:team`）](#通用分队-apiutilsteam)
5. [玩家工具（`player`）](#玩家工具player)
6. [通用小工具（`utils`）](#通用小工具utils)
7. [命令执行 / 经验](#命令执行--经验)
8. [TNT 爆炸模拟（`cmdtnt`）](#tnt-爆炸模拟cmdtnt)
9. [给新游戏接线](#给新游戏接线)

---

## 通用约定

- 公共计分板：
  - `state`：长期状态（如 `utils.reset.active state`）；
  - `board`：临时状态；
  - `temp`：临时数据（父调用结束即失效）。
- 公共存储：
  - `storage utils:reset`：重置配置与过程状态；
  - `storage minecraft:utils_tmp`：分队 API 的临时数据；
  - `storage minecraft:temp`：命令列表执行的临时数据。
- 宏函数（`$` 行）调用时必须给全参数；字符串参数直接插入，不需要引号。
- 依赖 `map_main/setup.mcfunction` 声明计分板目标（如 `cmdtnt.*`）；新增计分板请在那里补声明。
- 分队 API 依赖 `map_all` 的组队系统 `minecraft:team/api/party_pick`；没有该函数时会退化为随机分。

---

## 区域重置 API（`utils:reset`）

把一块“游戏区域”清成空气，再把“快照源区域”分批复制（`clone`）到“粘贴目标”，最后执行收尾函数。
典型用于小游戏每局开始前的地图复位。

### 调用方需要做什么

1. 在 tick 里驱动：
   ```mcfunction
   execute if score utils.reset.active state matches 1 run function utils:reset/tick
   ```
2. 提供配置（见下）。
3. 启动后每 tick 由上面的调用推进；完成后 `active` 自动归 0。

### 启动

```mcfunction
function utils:reset/start {map:"mogu"}
```

`start` 会把 `storage utils:reset maps.<id>` 复制到 `current`，然后调用 `begin`。
如果配置里没有 `game`，会自动使用全局的 `storage utils:reset game`。
也可以自己写好 `current` 后直接调用 `function utils:reset/begin`。

### 配置结构（`storage utils:reset current`）

请注意下列格式仅为了方便观察换行，实际使用需要添加`\`进行换行或者不换行。

```snbt
{
  display: "显示名（传给 on_step，用做标题/进度条）",
  game: {
    dimension: "minecraft:overworld",
    min: [x, y, z],
    max: [x, y, z]
  },
  copy: {
    source_dimension: "minecraft:airworld",
    source_min: [x, y, z],
    source_max: [x, y, z],
    dest_dimension: "minecraft:overworld",
    dest_min: [x, y, z]
  },
  setup: "命名空间:路径",        // 复制完成后、清 forceload 前执行（生成点位/标记）
  fillbiome: "minecraft:plains", // 可选：复制时把粘贴盒填成该生物群系
  on_step: "命名空间:路径",      // 每批完成后执行（进度显示，可选）
  on_finish: "命名空间:路径"     // 全部完成后执行（重新加游玩区 forceload、开局逻辑）
}
```

- `game`：清场范围；**粘贴盒之外的部分会被清成空气**，粘贴盒本身由复制覆盖。
- `copy`：源区域尺寸决定粘贴盒大小：粘贴盒 = `dest_min` + `(source_max - source_min)`。
- `fillbiome`（可选）：复制时按 16 层（区块段 Y 边界）对当前组目标条带执行 `fillbiome`（组末尾补最后不足 16 层），把粘贴盒填成该生物群系（写生物群系 id，例如 `"minecraft:plains"`）。
- `setup` 在复制完成后、完整目标粘贴盒临时 forceload 已加载时执行；`on_finish` 在全部临时 forceload 已移除后执行。

### 生命周期

1. `start` / `begin`
   - 检查 `active`，初始化 `done/total/phase/cd/ready`；
   - 读取每批上限与间隔（见下）；
   - 计算游戏区域、源区域、粘贴盒；
   - 按阶段加临时 forceload：有 `game` 时只加载清场游戏区域（`fl_stage=1`）；无 `game` 时由 `copy_init` 按条带分组加载；
   - 进入阶段 0（没有 `game` 时直接进入阶段 6）。
2. 每 tick `tick`：
   - 未加载完 → `check_loaded` 按当前 `fl_stage` 只检查该阶段需要的区域角点，直到 `ready=1`；
   - 间隔 `utils.reset.interval` tick 执行一批；
   - 阶段 0..5 清场；
   - 阶段 6 复制：按区块列把源区域切成若干水平条带组，逐组执行「`forceload add` 本组源/目标条带 → 等加载 → clone 本组全部高度层 → `forceload remove` → 下一组」（`copy_init` / `copy_group_begin` / `copy_next_group` / `copy_group_remove`）；
   - 每批完成后调用 `on_step`。
3. 阶段 6 最后一组完成 → `copy_clone_done`：移除最后组条带 forceload，给完整目标粘贴盒加 forceload（`fl_stage=3`），进入阶段 7 等待目标区加载。
4. 阶段 7 加载完成 → `finish`：
   - `active=0`；
   - 执行 `setup`（需要完整目标粘贴盒已加载）；
   - 移除目标粘贴盒 forceload（`fl_stage=0`）；
   - 执行 `on_finish`（由调用方重新添加游玩区永久 forceload）；
   - 删除 `current`。

### 清场阶段

粘贴盒 = 源区域尺寸映射到 `dest_min`。阶段 0..5 把 `game` 中“粘贴盒之外”的部分清成空气：

| 阶段 | 清场范围 |
|---|---|
| 0 | 粘贴盒下方（`game.min.y` ~ `粘贴盒.min.y - 1`） |
| 1 | 粘贴盒上方（`粘贴盒.max.y + 1` ~ `game.max.y`） |
| 2 | 西侧（`game.min.x` ~ `粘贴盒.min.x - 1`，只取粘贴盒 y 范围） |
| 3 | 东侧（`粘贴盒.max.x + 1` ~ `game.max.x`，只取粘贴盒 y 范围） |
| 4 | 北侧（`game.min.z` ~ `粘贴盒.min.z - 1`，只取粘贴盒 x/y 范围） |
| 5 | 南侧（`粘贴盒.max.z + 1` ~ `game.max.z`，只取粘贴盒 x/y 范围） |
| 6 | 按水平区块列条带分组复制源区域 → 粘贴盒（`clone ... strict`）；配置了 `fillbiome` 时每 16 层执行一次 `fillbiome` |
| 7 | 加载完整目标粘贴盒给 `setup` 收尾（不复制） |

### 分批与性能

- 清场每批上限：`bw.max_blocks_per_clear state`（起床战争在 `bedwars/setup` 写默认 `262144`；API 未配置兜底 `32768`，`utils.reset.clear`），且不超过游戏规则上限 `utils.reset.fmax`。
- 复制每批上限：`bw.max_blocks_per_copy state`（起床战争在 `bedwars/setup` 写默认 `20000`；API 未配置兜底 `32768`，`utils.reset.cmax`），且不超过游戏规则上限。
- 每批间隔：`bw.reset.interval state`（默认 1 tick）。
- 清场分批自动选择：
  - 一层方块数 `dx*dz ≤ 每批上限` → **整层模式**；
  - 否则把一层拆成若干 X 条带 → **条带模式**。
- 复制分组：每组横向跨 `floor(cmax / (源 z 长度 * 16))` 个完整区块列（至少 1），组内按 Y 一层一条 clone（条带宽度 × z 长度 ≤ 每批上限）；逐组 forceload/remove，避免同时加载整张源区域和目标区域。
- `fill` / `clone` 都用 `strict`（不触发方块更新）。

### 中止

```mcfunction
function utils:reset/cancel
```

仅当 `active=1` 时生效：停止推进、按当前 `fl_stage` 移除对应阶段的临时 forceload、删除 `current`。
**不会**执行 `setup` / `on_finish`。

### 加载检查（`check_loaded`）

按当前阶段只等待实际加了 forceload 的区域：

- `fl_stage=1`（清场）：只检查游戏区域 min / max 角（`check_loaded_game`）；
- `fl_stage=2`（复制）：检查当前条带组的源条带/目标条带 min / max 角（`check_loaded_copy`）；
- `fl_stage=3`（收尾）：检查完整目标粘贴盒 min / max 角（`check_loaded_dest`）。

全部加载后 `ready=1`，才开始清场/复制。

### 主要状态键（`state` 计分板）

| 键 | 含义 |
|---|---|
| `utils.reset.active` | 1 = 重置进行中 |
| `utils.reset.ready` | 1 = 区块已加载 |
| `utils.reset.phase` | 当前阶段（0..5 清场 / 6 复制 / 7 目标区准备收尾） |
| `utils.reset.done` / `total` | 当前阶段进度 / 总批次数（小进度） |
| `utils.reset.big_now` / `big_total` | 当前阶段序号 / 总阶段数（1-based 大进度） |
| `utils.reset.cd` / `interval` | 批间隔倒计时 / 配置间隔 |
| `utils.reset.cmax` | 复制每批上限（已被游戏规则上限夹紧） |
| `utils.reset.clear` | 清场每批上限（已被游戏规则上限夹紧） |
| `utils.reset.fmax` | 游戏规则 `max_block_modifications` 上限 |
| `utils.reset.fl_stage` | 当前临时 forceload 阶段：0 无 / 1 游戏清场区 / 2 当前复制组源+目标条带 / 3 完整目标粘贴区 |
| `utils.reset.mode` | 0 = 整层，1 = 条带 |

---

## 自动分条 forceload

`/forceload` 单条命令最多 **256 区块**，超过会报“区域过大（最大256）”。
下面两个函数会按 x 方向区块数自动计算每条能放多少 z 区块，逐条执行：

```mcfunction
data modify storage utils:reset fr.dim set value "minecraft:overworld"
data modify storage utils:reset fr.x1 set value -492
data modify storage utils:reset fr.z1 set value 1521
data modify storage utils:reset fr.x2 set value -116
data modify storage utils:reset fr.z2 set value 1899

function utils:reset/forceload_add
# 移除用同样的参数：
function utils:reset/forceload_remove
```

- `x1/z1` 最小角，`x2/z2` 最大角，**方块坐标**。
- 自动分条：`nx` = x 方向区块数，每条最多 `256 / nx` 个 z 区块。
- 限制：x 方向区块数不能超过 256（更宽需要再拆 x）。
- 不改变调用者状态；只读取 `fr`，用 `fl` 组装宏命令。

封装：

| 函数 | 作用 |
|---|---|
| `utils:reset/forceload_add` / `forceload_remove` | 任意区域自动分条 |
| `utils:reset/forceload_game` / `forceload_remove_game` | 对 `current.game` 自动分条 |
| `utils:reset/forceload_all` / `forceload_remove_all` | 手动封装：源区域 + 目标区域 + 游戏区域（重置流程不再使用） |

> 重置流程不再全程 `forceload_all`：清场阶段只加载游戏清场区；复制阶段按条带分组局部加载源/目标条带，复制完一组即移除；收尾阶段只加载完整目标粘贴盒。`forceload_all/remove_all` 仅保留作为手动封装。
> 游玩区域的**永久** forceload 由调用方在 `on_finish` 里自行添加/移除。
> 例如起床战争用 `bedwars/resets/area_forceload_add/remove`，区域取自 `storage utils:reset game`。

---

## 通用分队 API（`utils:team`）

把一批玩家尽量平均地分到若干队伍，**队伍数量 = 列表长度**，并默认**组队优先**：同一组队尽量分到同一队，
放不下才拆开随机分。

### 普通分队（列表是 MC 队伍名）

```mcfunction
function utils:team/distribute {players:"@a[tag=game.wait]",teams:["teama","teamb"],after:""}
```

### 自定义命令分队（列表是命令）

```mcfunction
function utils:team/distribute_cmd {players:"@a[tag=game.wait]",cmds:["function game/join/a","function game/join/b"]}
```

参数：

- `players`：玩家选择器。
- `teams` / `cmds`：列表，长度 = 队伍数量。`cmds` 不能留空串。
- `after`（仅普通分队）：分配完成后，**以每个被分配玩家为执行者**运行一次；不需要写 `""`。三个参数都要写全。
- `cmds` 里的命令同样是**以被分配的玩家为执行者**运行，可以正常使用 `@s`。

分配规则：

- 每队上限 `cap = ceil(候选人数 / 队伍数)`，按开始分配前人数算一次。
- 每批进“当前人数最少的一队”，且不超过该队空位；因此人数始终尽量均匀。
- 组队判定复用 `minecraft:team/api/party_pick`（`map_all`）；没有组队系统时退化为每次随机一人。
- **同一 tick 内不要并发调用多次**（共用临时标签/分数）。

内部临时数据（运行完会清理）：`utils.team.pool`、`team.batch`、`tmp.utils.*`、
`storage minecraft:utils_tmp team`。

实现文件：

- `team/distribute.mcfunction` / `team/distribute_cmd.mcfunction`：入口。
- `team/lib/start.mcfunction`：校验参数、收候选池、算上限、清空人数记录。
- `team/lib/step.mcfunction`：主循环。
- `team/lib/min_i.mcfunction`：宏，找人数最少的一队。
- `team/lib/apply_i.mcfunction`：宏，处理这一批人（含人数统计与 `after`）。
- `team/lib/apply_team.mcfunction`：宏，`team join <队> <这一批人>`。
- `team/lib/run_cmd_on_batch.mcfunction`：宏，让这一批人每人执行一条命令。

---

## 玩家工具（`player`）

| 函数 | 作用 |
|---|---|
| `player:cleartags` | 把玩家重置回大厅状态：清大量游戏标签、经验、属性修改、进度、配方、末影箱、出生点（`188 120 26`）、玩家自己丢出的末影珍珠等 |
| `player:clear_effect_and_item` | `title reset` + 清背包 + 清效果 + 清空末影箱 |
| `player:empty_enderchest` | 把末影箱 27 格置空 |
| `player:full_health` | 给抗火/抗性/瞬间治疗/饱和（用于进入游戏前） |
| `player:checkenderpearl` | 检查执行者末影珍珠的 Owner 是否等于当前玩家（`temp.ender.p.*`），返回 0/1 |
| `player:spec_mode/tip` | 全局旁观者提示（含退出方式） |
| `player:loot_item/bundle` | 把玩家背包 + 装备打包成一个包裹物品（名字取自 overworld `0 -1 0` 的告示牌） |
| `player:loot_item/ground` | 按维度/游戏把掉落物放到地面；没有专门规则时走包裹 |

`loot_item` 目录下还有 `ground/overworld`、`ground/hunger`、`ground/cloudwars` 等分维度实现。

---

## 通用小工具（`utils`）

| 函数 | 参数 | 作用 |
|---|---|---|
| `utils:random` | `{min,max}` | 返回 `min..max` 的随机整数（用 `/return`，配合 `execute store result` 使用） |
| `utils:tp` | `{x,y,z}` | 把执行者传送到坐标 |
| `utils:damage` | `{target,damage,type,by}` | 对目标造成指定类型伤害 |
| `utils:get_arr_idx` | `{target,from,idx}` | `data modify <target> set from <from>[idx]` |
| `utils:get_arr_idx_and_del` | 同上 | 取完后再删除该下标 |
| `utils:run_commands_arrs` | `{commands:[...]}` | 按顺序执行一组命令（内部逐条用 `cmd:run_cmd`） |
| `utils:show_dialog` | `{dialog_tmp}` | `dialog show @s <dialog>` |

注意：

- `utils:random` 示例：
  ```mcfunction
  execute store result score temp.value board run function utils:random {min:1,max:6}
  ```
- `utils:run_commands_arrs` 里的命令是**运行时拼出来执行**的，写错会在调用时报解析错误，不是加载错误。

---

## 命令执行 / 经验

| 函数 | 参数 | 作用 |
|---|---|---|
| `cmd:run_cmd` | `{command:"..."}` | 执行任意一条命令（宏） |
| `cmd:run_from_block` | `{Command:"..."}` | 同上（参数首字母大写，供告示牌等场景） |
| `xp:add` | `{xp:N}` | `xp add @s N levels` |

`utils:run_commands_arrs` 内部就是靠 `cmd:run_cmd` 逐条执行命令列表。

---

## TNT 爆炸模拟（`cmdtnt`）

用射线采样模拟 TNT/火焰弹爆炸：只按规则破坏方块并生成掉落物，不依赖原版爆炸实体。

### 入口

```mcfunction
# 只做“射线采样 + 方块销毁”（无音效/粒子/伤害）
function cmdtnt:rays {range:69,profile:"big"}

# 完整爆炸：射线 + 音效 + 粒子 + 苦力怕（伤害/击退）
function cmdtnt:tntpick
```

- `range`：初始强度预算。沿射线每 0.5 格扣 5，穿过可爆破方块再按抗性额外扣。
  - 末地石 30 / 深色橡木木板·梯子·切制砂岩 10 / 羊毛 3。
  - 大致距离 ≈ `0.5 × (ceil(range/5) − 1)`：`69 → 6.5 格`，`35 → 3.0 格`。
- `profile`：
  - `"big"`：羊毛 / 深色橡木木板 / 梯子 / 切制砂岩 / 末地石（TNT 羊用）。
  - `"small"`：只破坏羊毛 / 深色橡木木板 / 梯子 / 切制砂岩（火焰弹用）。
  - 抗性衰减两档相同，`profile` 只决定“能不能炸掉”。

### 实现要点

- 爆炸状态存在标记实体自身的 `cmdtnt.*` 分数上，同一刻多次爆炸互不干扰。
- 每格方块最多一条 `cmd.tnt.boom` 标记，销毁阶段“一格方块 → 一次掉落 + 一次 `setblock`”。
- 先清旧掉落物，再销毁方块；顺序不能反（否则会清掉刚炸出来的掉落物）。
- 刚生成的掉落物会短暂设为 `Invulnerable`，避免被随后的苦力怕爆炸吃掉。

### 文件

| 文件 | 作用 |
|---|---|
| `cmdtnt:rays` | 射线爆破入口（宏：`range` / `profile`） |
| `cmdtnt:tntpick` | 完整爆炸（射线 + 音效 + 粒子 + 苦力怕） |
| `cmdtnt:tnt/roundandshoot_x` | 12 个水平方向 |
| `cmdtnt:tnt/roundandshoot_y` | 每条经线 13 个俯仰角 |
| `cmdtnt:tnt/tntgo` | 射线步进与强度衰减 |
| `cmdtnt:tnt/mark` | 给方块留唯一待破坏标记 |
| `cmdtnt:tnt/lootblock` | 销毁方块 + 生成掉落物 |
| `cmdtnt:tags/block/*` | 可爆破方块与抗性分组（`tnt_0_8` / `tnt_3` / `tnt_9` / `tnt_breakable*`） |

计分板 `cmdtnt.x/y/range/go/age` 在 `map_main/setup.mcfunction` 中声明。

---

## 给新游戏接线

### 使用重置 API

1. 在游戏的 tick 里驱动：
   ```mcfunction
   execute if score utils.reset.active state matches 1 run function utils:reset/tick
   ```
2. 在 `storage utils:reset maps.<id>` 写入地图配置（`copy` / `setup` / `on_step` / `on_finish`）。
   没有单独 `game` 时使用全局 `storage utils:reset game`；需要时自行写入自己的 `game`。
3. `setup` 里生成地图点位/标记/文字（此时复制已完成，目标粘贴区临时 forceload 仍在；源区域/清场区 forceload 已移除）。
4. `on_finish` 里重新添加游玩区 forceload（大区域请用 `utils:reset/forceload_add`），并做开局逻辑。
5. 调整性能参数（可选）：
   ```mcfunction
   scoreboard players set <game>.max_blocks_per_copy state 10000
   scoreboard players set <game>.max_blocks_per_clear state 32768
   scoreboard players set <game>.reset.interval state 1
   ```
   重置 API 默认读 `bw.max_blocks_per_copy` / `bw.max_blocks_per_clear` / `bw.reset.interval`。

### 使用分队 API

```mcfunction
function utils:team/distribute_cmd {players:"@a[tag=game.wait]",cmds:["function game/join/a","function game/join/b"]}
```

注意调用点必须是“整批一次调用”，不要写成 `execute as @a[...] run function ...`（会把全体重分 N 遍）。

### 使用爆炸模拟

```mcfunction
execute at <位置> run function cmdtnt:rays {range:69,profile:"big"}
```

需要音效/粒子/伤害时改为调用 `cmdtnt:tntpick`（同样是“在爆炸位置执行”）。
