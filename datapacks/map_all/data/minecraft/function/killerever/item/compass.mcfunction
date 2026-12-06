##
## 密室杀手：雷达（actionbar 只显示最近玩家距离）
##
execute unless score killer.state state matches 2 run return 0
tag @a remove killer.compass.target
tag @a remove killer.compass.self
tag @s add killer.compass.self
execute as @e[type=player,gamemode=adventure,tag=!killer.compass.self,sort=nearest,limit=1] run tag @s add killer.compass.target
execute unless entity @e[tag=killer.compass.target,limit=1] run return run function minecraft:killerever/item/compass_none

function minecraft:killerever/item/compass_distance
title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格"]
playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 1.6 1
tag @a remove killer.compass.target
tag @a remove killer.compass.self
