##
## 雪山村庄：冻僵——传送到最近的营火
##
scoreboard players set @s killer.cold 30
scoreboard players set @s killer.cold.cd 10
title @s title "§b§l你被冻僵了"
title @s subtitle "§7被送回了最近的营火旁"
tellraw @s ["§b你被冻僵了，被送回了最近的营火旁。"]
effect give @s minecraft:blindness 2 0 true
effect give @s minecraft:slowness 3 3 true
playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 1 0.8 1
execute at @s run tp @s @e[tag=killer.cold.heater,sort=nearest,limit=1]
