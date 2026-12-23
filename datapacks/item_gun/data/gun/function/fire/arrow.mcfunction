# 抛射物行为档：箭（等价旧版：朝向向量 * 2）
execute unless data storage gun:shot {source:"api"} as @s at @s in overworld positioned 0.0 0.0 0.0 run summon marker ^ ^ ^2 {Tags:["gun.vec","gun.vec.new"]}
execute if data storage gun:shot {source:"api"} in overworld positioned 0.0 0.0 0.0 run summon marker ^ ^ ^2 {Tags:["gun.vec","gun.vec.new"]}
execute unless data storage gun:shot {source:"api"} as @s at @s anchored eyes rotated as @s run summon arrow ^ ^ ^1 {Tags:["gun.vanilla","gun.vanilla.new"],SoundEvent:"minecraft:entity.player.attack.crit",damage:4.0d,HasBeenShot:0b}
execute if data storage gun:shot {source:"api"} run summon arrow ^ ^ ^1 {Tags:["gun.vanilla","gun.vanilla.new"],SoundEvent:"minecraft:entity.player.attack.crit",damage:4.0d,HasBeenShot:0b,Motion:[0d,0d,0d]}

execute store result entity @e[tag=gun.vanilla.new,type=arrow,limit=1] Rotation[0] double 0.01 run data get entity @s Rotation[0] -100
execute store result entity @e[tag=gun.vanilla.new,type=arrow,limit=1] Rotation[1] double 0.01 run data get entity @s Rotation[1] -100
data modify entity @e[tag=gun.vanilla.new,type=arrow,limit=1] Owner set from entity @s UUID
data modify entity @e[tag=gun.vanilla.new,type=arrow,limit=1] Motion set from entity @e[tag=gun.vec.new,limit=1] Pos
scoreboard players set #gun.vdmg temp 4
execute unless data storage gun:shot {source:"api"} store result score #gun.vdmg temp run data get entity @s SelectedItem.components."minecraft:custom_data".gun_data.damage 10
execute if data storage gun:shot {source:"api"} store result score #gun.vdmg temp run data get storage gun:shot params.damage 10
execute if score #gun.vdmg temp matches ..0 run scoreboard players set #gun.vdmg temp 40
execute store result entity @e[tag=gun.vanilla.new,type=arrow,limit=1] damage double 0.1 run scoreboard players get #gun.vdmg temp
tag @e[tag=gun.vanilla.new] remove gun.vanilla.new
kill @e[tag=gun.vec.new]
tag @e[tag=gun.vec] remove gun.vec
return 1
