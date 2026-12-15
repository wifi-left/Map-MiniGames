##
## 密室杀手：雷达（actionbar 显示最近玩家距离与方位）
##
execute unless score killer.state state matches 2 run return 0
tag @a remove killer.compass.target
tag @a remove killer.compass.self
tag @s add killer.compass.self
execute as @e[type=player,gamemode=adventure,tag=!killer.compass.self,sort=nearest,limit=1] run tag @s add killer.compass.target
execute unless entity @e[tag=killer.compass.target,limit=1] run return run function minecraft:killerever/item/compass_none

function minecraft:killerever/item/compass_distance
function minecraft:killerever/item/compass_direction
execute if score killer.dir.idx board matches 1 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：前"]
execute if score killer.dir.idx board matches 2 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：前右"]
execute if score killer.dir.idx board matches 3 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：右"]
execute if score killer.dir.idx board matches 4 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：后右"]
execute if score killer.dir.idx board matches 5 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：后"]
execute if score killer.dir.idx board matches 6 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：后左"]
execute if score killer.dir.idx board matches 7 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：左"]
execute if score killer.dir.idx board matches 8 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格 §7| §a方位：前左"]
execute if score killer.dir.idx board matches 0 run title @s actionbar ["§b最近玩家距离：§e",{"score":{"name":"killer.dist.dist","objective":"board"}}," 格"]
playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 1.6 1
tag @a remove killer.compass.target
tag @a remove killer.compass.self
