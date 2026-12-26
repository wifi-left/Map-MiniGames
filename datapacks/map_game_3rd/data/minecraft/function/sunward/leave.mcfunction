##
## 阳光守卫战：中途离场清理（执行者 = 离场玩家；由 player:cleartags 调用）
##
tag @s remove sunward.play
tag @s remove sunward.red
tag @s remove sunward.blue
tag @s remove sunward.def
tag @s remove sunward.atk
tag @s remove sunward.clicker
bossbar set minecraft:sunward players @a[tag=sunward.play]
scoreboard players reset @s sunward.sel
scoreboard players reset @s sunward.trigger
experience set @s 0 levels
experience set @s 0 points
clear @s *[custom_data~{sunward_item:1}]
item replace entity @s armor.chest with air
scoreboard players reset @s sunward.sel
scoreboard players reset @s sunward.trigger