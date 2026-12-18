##
## 节奏回响：调试——重置所有存活玩家的复现输入、倒计时与 8 件音符物品，并清理掉落物
## 状态要求：state 5（复现阶段）
##
execute unless score rhythm.state state matches 5 run return run tellraw @s ["§c[节奏回响调试] 仅复现阶段（state=5）可重置输入，当前 state=",{"score":{"name":"rhythm.state","objective":"state"}},"。"]
execute unless entity @a[team=rhythm,tag=rhythm.alive] run return run tellraw @s ["§c[节奏回响调试] 当前没有存活玩家。"]

# 清空本轮通过标记与输入进度，刷新 expect 为 seq[0]
tag @a[team=rhythm,tag=rhythm.alive] remove rhythm.passed
scoreboard players set @a[team=rhythm,tag=rhythm.alive] rhythm.progress 0
execute as @a[team=rhythm,tag=rhythm.alive] run function minecraft:rhythm/seq/refresh_expect

# 复现倒计时重置为本轮限时
scoreboard players operation rhythm.phase board = rhythm.limit board

# 清理掉落物并恢复 8 件音符物品
function minecraft:rhythm/item/kill_drops
execute as @a[team=rhythm,tag=rhythm.alive,gamemode=adventure] run function minecraft:rhythm/item/give
tellraw @s ["§a[节奏回响调试] 已重置全部存活玩家的进度、expect、复现倒计时、8 件音符物品与场地掉落物。"]
