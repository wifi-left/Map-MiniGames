##
## 节奏回响：调试——跳过播放/准备阶段，直接进入复现输入阶段
## 允许状态：3（播放中）/4（播放后准备）；复用 rhythm/input/start 的限时与输入初始化
##
execute if score rhythm.state state matches 5 run return run tellraw @s ["§e[节奏回响调试] 当前已在复现阶段（state=5），如需重置输入请使用 reset_input。"]
execute unless score rhythm.state state matches 3..4 run return run tellraw @s ["§c[节奏回响调试] 仅播放/准备阶段（state=3 或 4）可跳过，当前 state=",{"score":{"name":"rhythm.state","objective":"state"}},"。"]
execute unless entity @a[team=rhythm,tag=rhythm.alive] run return run tellraw @s ["§c[节奏回响调试] 当前没有存活玩家。"]

# 确保音符物品齐备后先置为播放后准备状态，再调用 input/start
execute as @a[team=rhythm,tag=rhythm.alive,gamemode=adventure] run function minecraft:rhythm/item/ensure
scoreboard players set rhythm.state state 4
function minecraft:rhythm/input/start
tellraw @s ["§a[节奏回响调试] 已跳过播放/准备，直接进入复现阶段。"]
