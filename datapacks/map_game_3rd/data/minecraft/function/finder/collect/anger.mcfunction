##
## 采蜜大作战：激怒蜜蜂（执行者为采集者，执行位置 = 被采危险蜂巢方块）
## 在蜂巢下方一格生成 1~3 只蜜蜂（不与玩家重叠），设为一直愤怒、目标指向采集者
##
execute store result score finder.anger.n board run random value 1..3

summon minecraft:bee ~ ~-1 ~ {Tags:["finder.bee","finder.bee.new"],PersistenceRequired:1b,DeathLootTable:"minecraft:empty",anger_end_time:9223372036854775807L}
data modify entity @e[type=bee,tag=finder.bee.new,limit=1,sort=nearest] angry_at set from entity @s UUID
tag @e[type=bee,tag=finder.bee.new] remove finder.bee.new
scoreboard players remove finder.anger.n board 1

execute if score finder.anger.n board matches 1.. run summon minecraft:bee ~0.6 ~-1 ~ {Tags:["finder.bee","finder.bee.new"],PersistenceRequired:1b,DeathLootTable:"minecraft:empty",anger_end_time:9223372036854775807L}
execute if score finder.anger.n board matches 1.. run data modify entity @e[type=bee,tag=finder.bee.new,limit=1,sort=nearest] angry_at set from entity @s UUID
execute if score finder.anger.n board matches 1.. run tag @e[type=bee,tag=finder.bee.new] remove finder.bee.new
execute if score finder.anger.n board matches 1.. run scoreboard players remove finder.anger.n board 1

execute if score finder.anger.n board matches 1.. run summon minecraft:bee ~-0.6 ~-1 ~ {Tags:["finder.bee","finder.bee.new"],PersistenceRequired:1b,DeathLootTable:"minecraft:empty",anger_end_time:9223372036854775807L}
execute if score finder.anger.n board matches 1.. run data modify entity @e[type=bee,tag=finder.bee.new,limit=1,sort=nearest] angry_at set from entity @s UUID
execute if score finder.anger.n board matches 1.. run tag @e[type=bee,tag=finder.bee.new] remove finder.bee.new

tellraw @s ["§c你激怒了蜜蜂！快跑！"]
execute at @s run playsound minecraft:entity.bee.hurt player @s ~ ~ ~ 1 0.6 1
