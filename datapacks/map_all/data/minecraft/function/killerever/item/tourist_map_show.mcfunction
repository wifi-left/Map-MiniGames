##
## 巨树度假村：游客地图测距（最近两名玩家）
##
execute unless score killer.state state matches 2 run tag @s remove killer.map.show
execute unless score killer.state state matches 2 run return 0

tag @a remove killer.map.t1
tag @a remove killer.map.t2
tag @a remove killer.compass.target
tag @a remove killer.compass.self
tag @s add killer.compass.self

# 最近
execute as @e[type=player,gamemode=adventure,tag=!killer.compass.self,sort=nearest,limit=1] run tag @s add killer.map.t1
execute if entity @e[tag=killer.map.t1,limit=1] run tag @e[tag=killer.map.t1,limit=1] add killer.compass.target
execute if entity @e[tag=killer.map.t1,limit=1] run function minecraft:killerever/item/compass_distance
execute if entity @e[tag=killer.map.t1,limit=1] run scoreboard players operation killer.map.d1 board = killer.dist.dist board

# 第二近
tag @a remove killer.compass.target
execute as @e[type=player,gamemode=adventure,tag=!killer.compass.self,tag=!killer.map.t1,sort=nearest,limit=1] run tag @s add killer.map.t2
execute if entity @e[tag=killer.map.t2,limit=1] run tag @e[tag=killer.map.t2,limit=1] add killer.compass.target
execute if entity @e[tag=killer.map.t2,limit=1] run function minecraft:killerever/item/compass_distance
execute if entity @e[tag=killer.map.t2,limit=1] run scoreboard players operation killer.map.d2 board = killer.dist.dist board

# 显示
execute unless entity @e[tag=killer.map.t1,limit=1] run title @s actionbar ["§e游客地图 §7· §7附近没有其他玩家"]
execute if entity @e[tag=killer.map.t1,limit=1] unless entity @e[tag=killer.map.t2,limit=1] run title @s actionbar ["§e游客地图 §7· §b最近玩家 §f",{"score":{"name":"killer.map.d1","objective":"board"}}," §7格"]
execute if entity @e[tag=killer.map.t2,limit=1] run title @s actionbar ["§e游客地图 §7· §b最近 §f",{"score":{"name":"killer.map.d1","objective":"board"}}," §7格 §8| §b第二近 §f",{"score":{"name":"killer.map.d2","objective":"board"}}," §7格"]

tag @a remove killer.map.t1
tag @a remove killer.map.t2
tag @a remove killer.compass.target
tag @a remove killer.compass.self
scoreboard players remove @s killer.util 1
execute if score @s killer.util matches ..0 run tag @s remove killer.map.show
