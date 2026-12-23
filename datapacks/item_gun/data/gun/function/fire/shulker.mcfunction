# 抛射物行为档：潜影贝子弹（等价旧版：朝向向量 * 1）
execute unless data storage gun:shot {source:"api"} as @s at @s rotated as @s positioned 0.0 0.0 0.0 run summon marker ^ ^ ^2 {Tags:["gun.vec","gun.vec.new"]}
execute if data storage gun:shot {source:"api"} positioned 0.0 0.0 0.0 run summon marker ^ ^ ^1 {Tags:["gun.vec","gun.vec.new"]}
execute unless data storage gun:shot {source:"api"} as @s at @s anchored eyes rotated as @s run summon shulker_bullet ^ ^ ^1 {Tags:["gun.vanilla","gun.vanilla.new"],NoGravity:true}
execute if data storage gun:shot {source:"api"} run summon shulker_bullet ^ ^ ^1 {Tags:["gun.vanilla","gun.vanilla.new"],NoGravity:true}
data modify entity @e[tag=gun.vanilla.new,type=shulker_bullet,limit=1] Owner set from entity @s UUID
data modify entity @e[tag=gun.vanilla.new,type=shulker_bullet,limit=1] Motion set from entity @e[tag=gun.vec.new,limit=1] Pos
tag @e[tag=gun.vanilla.new] remove gun.vanilla.new
kill @e[tag=gun.vec.new]
tag @e[tag=gun.vec] remove gun.vec
return 1
