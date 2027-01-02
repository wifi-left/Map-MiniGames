##
## 打地鼠：目标生成节奏（每 tick 调用）
## 同时存在目标数：<8 人 1 个，>=8 人 2 个；间隔按对局时间由 second 更新为 lo..hi
##
# 统计在局冒险玩家并确定并发上限
scoreboard players set whack.tmp.pcount board 0
execute as @a[team=whack,scores={whack.cd=0..},gamemode=adventure] run scoreboard players add whack.tmp.pcount board 1
scoreboard players set whack.tmp.cap board 1
execute if score whack.tmp.pcount board matches 8.. run scoreboard players set whack.tmp.cap board 2

# 已达同时上限：暂停生成计时
execute if score whack.active board >= whack.tmp.cap board run return 0

# 未达上限：递减生成计时，到 0 时生成一个目标
scoreboard players remove whack.spawn.timer board 1
execute if score whack.spawn.timer board matches 1.. run return 0
scoreboard players set whack.spawn.attempts board 0
function minecraft:whack/spawn/pick_slot

# 设置下一次出现间隔（随机 lo..hi）
execute store result score whack.t.r temp run random value 0..1000
scoreboard players operation whack.t.r temp *= whack.spawn.span board
scoreboard players set whack.t.k temp 1000
scoreboard players operation whack.t.r temp /= whack.t.k temp
scoreboard players operation whack.t.r temp += whack.spawn.lo board
scoreboard players operation whack.spawn.timer board = whack.t.r temp
