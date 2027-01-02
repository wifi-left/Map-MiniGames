# 游戏正式开始：确定总时长 T，拆分缩圈阶段与结束倒计时，初始化缩圈/事件计时
# 总时长 T（秒）：默认按人数自动，再被时间设置覆盖（1 对应 2min，不再提供 1min 档）
# 自动档：2+ → 6min，6+ → 8min，10+ → 12min，20+ → 15min
scoreboard players set pillar.time tick 360

# 兜底：若仍有未分配位置而保持 adventure 的玩家，转为旁观并提示
execute as @a[team=pillar,gamemode=adventure] run function minecraft:pillar/map/fail_and_spec

scoreboard players set pillar.player tick 0
execute as @a[team=pillar,gamemode=survival] run scoreboard players add pillar.player tick 1

execute if score pillar.player tick matches 6.. run scoreboard players set pillar.time tick 480
execute if score pillar.player tick matches 10.. run scoreboard players set pillar.time tick 720
execute if score pillar.player tick matches 20.. run scoreboard players set pillar.time tick 900

execute if score pillar.time state matches 1 run scoreboard players set pillar.time tick 120
execute if score pillar.time state matches 2 run scoreboard players set pillar.time tick 180
execute if score pillar.time state matches 3 run scoreboard players set pillar.time tick 240
execute if score pillar.time state matches 4 run scoreboard players set pillar.time tick 300
execute if score pillar.time state matches 5 run scoreboard players set pillar.time tick 360
execute if score pillar.time state matches 6 run scoreboard players set pillar.time tick 420
execute if score pillar.time state matches 7 run scoreboard players set pillar.time tick 480
execute if score pillar.time state matches 8 run scoreboard players set pillar.time tick 540
execute if score pillar.time state matches 9 run scoreboard players set pillar.time tick 600
execute if score pillar.time state matches 10 run scoreboard players set pillar.time tick 900
execute if score pillar.time state matches 11 run scoreboard players set pillar.time tick 1200
execute if score pillar.time state matches 12 run scoreboard players set pillar.time tick 1500
execute if score pillar.time state matches 13 run scoreboard players set pillar.time tick 1800
# 兼容旧档位 14（原 30min）
execute if score pillar.time state matches 14 run scoreboard players set pillar.time tick 1800

# 总时长写入内部 tick 计时器
scoreboard players operation pillar.time.total tick = pillar.time tick
scoreboard players set c20 temp 20
scoreboard players set c1200 temp 1200
scoreboard players set c30 temp 30
scoreboard players set c100 temp 100
scoreboard players operation pillar.time.remain tick = pillar.time tick
scoreboard players operation pillar.time.remain tick *= c20 temp

# 缩圈阶段 = T*20 - 1200 tick（最后 1200 tick = 60 秒结束倒计时）
# 竖直阶段占 30%，水平阶段占剩余 70%
scoreboard players operation pillar.vert.remain tick = pillar.time.remain tick
scoreboard players operation pillar.vert.remain tick -= c1200 temp
scoreboard players operation pillar.vert.remain tick *= c30 temp
scoreboard players operation pillar.vert.remain tick /= c100 temp
scoreboard players operation pillar.horiz.remain tick = pillar.time.remain tick
scoreboard players operation pillar.horiz.remain tick -= c1200 temp
scoreboard players operation pillar.horiz.remain tick -= pillar.vert.remain tick
scoreboard players operation pillar.vert.total tick = pillar.vert.remain tick
scoreboard players operation pillar.horiz.total tick = pillar.horiz.remain tick

# 水平 36 轮间隔：前 12 轮 H/24，中间 12 轮 H/36，后 12 轮分配剩余时间（先慢后快）
scoreboard players set c24 temp 24
scoreboard players set c36 temp 36
scoreboard players set c72 temp 72
scoreboard players set c12 temp 12
scoreboard players operation pillar.round.int1 tick = pillar.horiz.remain tick
scoreboard players operation pillar.round.int1 tick /= c24 temp
scoreboard players operation pillar.round.int2 tick = pillar.horiz.remain tick
scoreboard players operation pillar.round.int2 tick /= c36 temp
# 前两组各 12 轮后，把剩余水平时间平均分给最后 12 轮，尽量减少整数取整造成的提前量
scoreboard players operation tmp.a temp = pillar.round.int1 tick
scoreboard players operation tmp.a temp *= c12 temp
scoreboard players operation tmp.b temp = pillar.round.int2 tick
scoreboard players operation tmp.b temp *= c12 temp
scoreboard players operation tmp.c temp = pillar.horiz.remain tick
scoreboard players operation tmp.c temp -= tmp.a temp
scoreboard players operation tmp.c temp -= tmp.b temp
scoreboard players operation pillar.round.int3 tick = tmp.c temp
scoreboard players operation pillar.round.int3 tick /= c12 temp
scoreboard players operation pillar.round.timer tick = pillar.round.int1 tick

# 初始化逻辑边界（满场 79×79，remove.now=-1）
scoreboard players set pillar.remove.now board -1
function minecraft:pillar/border/update_bounds

scoreboard players set pillar.phase board 3
scoreboard players set pillar.phase.changed board 0
scoreboard players set pillar.vert.h100 board 3800
scoreboard players set pillar.vert.display board 38
function minecraft:pillar/border/display_spawn
function minecraft:pillar/border/display_update
scoreboard players set pillar.border.refresh tick 0
scoreboard players set pillar.damage.tick tick -1
scoreboard players set pillar.2second tick 0

# 初始化随机事件计时：开局 60s 后首次触发，之后按告示牌设置间隔
# 设为 61：true_start 当秒的 wait_time 会立刻扣 1，使首次触发正好在开局 60 秒
scoreboard players set pillar.event.last tick 0
scoreboard players set pillar.event.time tick 61
execute unless score pillar.event.state state matches 0.. run scoreboard players set pillar.event.state state 0
function minecraft:pillar/event/update_interval

# 清理玩家身上的临时标签
tag @a[team=pillar] remove pillar.border.outside
tag @a[team=pillar] remove pillar.swap.pending
tag @a[team=pillar] remove pillar.swap.a
tag @a[team=pillar] remove pillar.swap.b
tag @a[team=pillar] remove pillar.event.target

execute as @a[team=pillar,gamemode=survival] at @s run function minecraft:pillar/map/true_start

scoreboard players set pillar.state state 3
execute as @a[team=pillar] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1
return 0
