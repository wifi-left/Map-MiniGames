# 随机事件入口：等权抽取 13 个事件，且不连续重复
execute if score pillar.event.state state matches 4 run return 0
title @a[team=pillar] title ["\u00a7d\u00a7l随机事件触发"]
execute as @a[team=pillar] at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1.4 1

scoreboard players set tmp.e temp 0
execute store result score tmp.e temp run random value 1..13
execute if score tmp.e temp = pillar.event.last tick run scoreboard players add tmp.e temp 1
execute if score tmp.e temp matches 14 run scoreboard players set tmp.e temp 1
scoreboard players operation pillar.event.last tick = tmp.e temp

execute if score tmp.e temp matches 1 run function minecraft:pillar/event/tnt_rain
execute if score tmp.e temp matches 2 run function minecraft:pillar/event/fireball
execute if score tmp.e temp matches 3 run function minecraft:pillar/event/give_item
execute if score tmp.e temp matches 4 run function minecraft:pillar/event/potion
execute if score tmp.e temp matches 5 run function minecraft:pillar/event/swap
execute if score tmp.e temp matches 6 run function minecraft:pillar/event/mob_rain
execute if score tmp.e temp matches 7 run function minecraft:pillar/event/lightning
execute if score tmp.e temp matches 8 run function minecraft:pillar/event/equipment
execute if score tmp.e temp matches 9 run function minecraft:pillar/event/glowing
execute if score tmp.e temp matches 10 run function minecraft:pillar/event/frenzy
execute if score tmp.e temp matches 11 run function minecraft:pillar/event/heal
execute if score tmp.e temp matches 12 run function minecraft:pillar/event/none
execute if score tmp.e temp matches 13 run function minecraft:pillar/event/wither_storm

scoreboard players operation pillar.event.time tick = pillar.event.interval tick
