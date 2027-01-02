##
## 兽圈争霸：红队捕获怪物（执行者=怪物）
##
execute unless score ranch.state state matches 3 run return 0
execute unless entity @s[tag=ranch.mob,tag=!ranch.mob.caught] run return 0
tag @s add ranch.mob.caught
team join ranch.red @s
data merge entity @s {NoAI:1b,Invulnerable:1b,PersistenceRequired:1b,Motion:[0.0d,0.0d,0.0d]}
effect give @s minecraft:glowing infinite 0 true
effect give @s minecraft:resistance infinite 25 true
scoreboard players add ranch.captured.red board 1
tellraw @a[team=ranch.red] ["§c红队 §a捕获了一只怪物！ §7当前捕获：§c",{"score":{"name":"ranch.captured.red","objective":"board"}}]
tellraw @a[team=ranch.blue] ["§c红队 §a捕获了一只怪物！ §7当前捕获：§c",{"score":{"name":"ranch.captured.red","objective":"board"}}]
title @a[team=ranch.red] actionbar ["§c红队捕获 +1 §7（累计 ",{"score":{"name":"ranch.captured.red","objective":"board"}},"）"]
title @a[team=ranch.blue] actionbar ["§c红队捕获 +1 §7（累计 ",{"score":{"name":"ranch.captured.red","objective":"board"}},"）"]
execute as @a[team=ranch.red] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
execute as @a[team=ranch.blue] at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.2 1
