##
## 阳光守卫战：清理本游戏玩家的物品、标签、计分、效果、经验与属性
##
bossbar set minecraft:sunward players
clear @s
effect clear @s
experience set @s 0 levels
experience set @s 0 points
tag @s remove sunward.play
tag @s remove sunward.red
tag @s remove sunward.blue
tag @s remove sunward.def
tag @s remove sunward.atk
tag @s remove sunward.clicker
scoreboard players reset @s sunward.sel
scoreboard players reset @s sunward.trigger
