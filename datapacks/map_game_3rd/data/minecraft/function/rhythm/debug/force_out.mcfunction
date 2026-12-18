##
## 节奏回响：调试——强制淘汰指定存活玩家
## 用法：/function minecraft:rhythm/debug/force_out {player:"<玩家名>"}
## 状态要求：state 2..6
##
execute unless score rhythm.state state matches 2..6 run return run tellraw @s ["§c[节奏回响调试] 仅对局进行中（state=2..6）可用，当前 state=",{"score":{"name":"rhythm.state","objective":"state"}},"。"]
scoreboard players set rhythm.dbg.found board 0
$execute if entity @a[team=rhythm,tag=rhythm.alive,name="$(player)"] run scoreboard players set rhythm.dbg.found board 1
execute if score rhythm.dbg.found board matches 0 run return run tellraw @s ["§c[节奏回响调试] 未找到存活玩家，无法淘汰（玩家不存在或已被淘汰）。"]
$execute as @a[team=rhythm,tag=rhythm.alive,name="$(player)"] run function minecraft:rhythm/eliminate
$tellraw @s ["§a[节奏回响调试] 已强制淘汰玩家 $(player)。"]
