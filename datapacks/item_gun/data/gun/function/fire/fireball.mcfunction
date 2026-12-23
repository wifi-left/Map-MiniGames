# 抛射物行为档：火球（等价旧版：朝向向量 * 0.25）
# say 1
execute unless data storage gun:shot {source:"api"} as @s at @s positioned 0.0 0.0 0.0 run summon marker ^ ^ ^0.25 {Tags:["gun.vec","gun.vec.new"]}
# tellraw @a [{nbt:"Pos",entity:"@e[type=marker,limit=1,tag=gun.vec.new]"}]
execute if data storage gun:shot {source:"api"} positioned 0.0 0.0 0.0 run summon marker ^ ^ ^0.25 {Tags:["gun.vec","gun.vec.new"]}
execute unless data storage gun:shot {source:"api"} as @s at @s anchored eyes rotated as @s run summon fireball ^ ^ ^1 {Tags:["gun.vanilla","gun.vanilla.new"],ExplosionPower:1,acceleration_power:0.4d}
execute if data storage gun:shot {source:"api"} run summon fireball ^ ^ ^1 {Tags:["gun.vanilla","gun.vanilla.new"],ExplosionPower:1,acceleration_power:0.4d}
data modify entity @e[tag=gun.vanilla.new,type=fireball,limit=1] Owner set from entity @s UUID
data modify entity @e[tag=gun.vanilla.new,type=fireball,limit=1] Motion set from entity @e[tag=gun.vec.new,limit=1] Pos
tag @e[tag=gun.vanilla.new] remove gun.vanilla.new
kill @e[tag=gun.vec.new]
tag @e[tag=gun.vec] remove gun.vec
return 1
