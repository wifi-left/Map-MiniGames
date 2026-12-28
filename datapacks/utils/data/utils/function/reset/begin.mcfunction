# 公共重置 API：初始化一次复位任务
# 配置结构（storage utils:reset current）：
#   display         显示名（传给 on_step，用作标题/进度条）
#   game            游戏区域（清理范围）：{dimension, min:[x,y,z], max:[x,y,z]}
#                   粘贴盒之外的部分会被清成空气；粘贴盒会被 clone 完整覆盖
#   copy            复制配置：{source_dimension, source_min, source_max, dest_dimension, dest_min}
#   setup           复制完成后执行的地图收尾函数
#   on_step         每批完成后执行的进度显示函数（可选）
#   on_finish       全部完成后执行的收尾函数
execute if score utils.reset.active state matches 1 run return 0
scoreboard players set utils.reset.active state 1
scoreboard players set utils.reset.done state 0
scoreboard players set utils.reset.cd state 0
scoreboard players set utils.reset.ready state 0
scoreboard players set utils.reset.one state 1

# 清场/复制每批上限：bw.max_blocks_per_clear / bw.max_blocks_per_copy；未配置默认 32768，且不超过游戏规则上限
scoreboard players set utils.reset.cmax state 0
execute store result score utils.reset.cmax state run scoreboard players get bw.max_blocks_per_copy state
execute if score utils.reset.cmax state matches ..0 run scoreboard players set utils.reset.cmax state 32768
scoreboard players set utils.reset.clear state 0
execute store result score utils.reset.clear state run scoreboard players get bw.max_blocks_per_clear state
execute if score utils.reset.clear state matches ..0 run scoreboard players set utils.reset.clear state 32768
execute store result score utils.reset.fmax state run gamerule max_block_modifications
execute if score utils.reset.fmax state matches ..0 run scoreboard players set utils.reset.fmax state 32768
execute if score utils.reset.cmax state > utils.reset.fmax state run scoreboard players operation utils.reset.cmax state = utils.reset.fmax state
execute if score utils.reset.cmax state matches ..0 run scoreboard players set utils.reset.cmax state 32768
execute if score utils.reset.clear state > utils.reset.fmax state run scoreboard players operation utils.reset.clear state = utils.reset.fmax state
execute if score utils.reset.clear state matches ..0 run scoreboard players set utils.reset.clear state 32768

# 每批间隔 tick：bw.reset.interval state；未配置按 1 tick
scoreboard players set utils.reset.interval state 0
execute store result score utils.reset.interval state run scoreboard players get bw.reset.interval state
execute if score utils.reset.interval state matches ..0 run scoreboard players set utils.reset.interval state 1

# 游戏区域
execute if data storage utils:reset current.game store result score utils.reset.gx0 state run data get storage utils:reset current.game.min[0]
execute if data storage utils:reset current.game store result score utils.reset.gy0 state run data get storage utils:reset current.game.min[1]
execute if data storage utils:reset current.game store result score utils.reset.gz0 state run data get storage utils:reset current.game.min[2]
execute if data storage utils:reset current.game store result score utils.reset.gx1 state run data get storage utils:reset current.game.max[0]
execute if data storage utils:reset current.game store result score utils.reset.gy1 state run data get storage utils:reset current.game.max[1]
execute if data storage utils:reset current.game store result score utils.reset.gz1 state run data get storage utils:reset current.game.max[2]

# 快照源区域
execute store result score utils.reset.sx0 state run data get storage utils:reset current.copy.source_min[0]
execute store result score utils.reset.sy0 state run data get storage utils:reset current.copy.source_min[1]
execute store result score utils.reset.sz0 state run data get storage utils:reset current.copy.source_min[2]
execute store result score utils.reset.sx1 state run data get storage utils:reset current.copy.source_max[0]
execute store result score utils.reset.sy1 state run data get storage utils:reset current.copy.source_max[1]
execute store result score utils.reset.sz1 state run data get storage utils:reset current.copy.source_max[2]

# 粘贴盒 = dest_min + 源区域尺寸
execute store result score utils.reset.cx0 state run data get storage utils:reset current.copy.dest_min[0]
execute store result score utils.reset.cy0 state run data get storage utils:reset current.copy.dest_min[1]
execute store result score utils.reset.cz0 state run data get storage utils:reset current.copy.dest_min[2]
scoreboard players operation utils.reset.cx1 state = utils.reset.sx1 state
scoreboard players operation utils.reset.cx1 state -= utils.reset.sx0 state
scoreboard players operation utils.reset.cx1 state += utils.reset.cx0 state
scoreboard players operation utils.reset.cy1 state = utils.reset.sy1 state
scoreboard players operation utils.reset.cy1 state -= utils.reset.sy0 state
scoreboard players operation utils.reset.cy1 state += utils.reset.cy0 state
scoreboard players operation utils.reset.cz1 state = utils.reset.sz1 state
scoreboard players operation utils.reset.cz1 state -= utils.reset.sz0 state
scoreboard players operation utils.reset.cz1 state += utils.reset.cz0 state

# 按阶段按需加载：清场阶段只加载游戏区域；复制阶段由 copy_init 按条带分组局部加载
scoreboard players set utils.reset.fl_stage state 0
execute if data storage utils:reset current.game run function utils:reset/forceload_game
execute if data storage utils:reset current.game run scoreboard players set utils.reset.fl_stage state 1

# 阶段 0..5 = 游戏区域挖掉粘贴盒后的 6 个盒子；阶段 6..7 = 分组复制 / 目标区准备收尾
# 大进度：当前阶段序号 / 总阶段数（1-based；有 game 时为 8 个阶段，无 game 时为 2 个阶段）
scoreboard players set utils.reset.big_now state 1
execute if data storage utils:reset current.game run scoreboard players set utils.reset.big_total state 8
execute unless data storage utils:reset current.game run scoreboard players set utils.reset.big_total state 2
scoreboard players set utils.reset.phase state 6
execute if data storage utils:reset current.game run scoreboard players set utils.reset.phase state 0

function utils:reset/init_phase
