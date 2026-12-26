##
## 阳光守卫战：参与者每轮准备（清包、恢复生命、传送本方出生点、发快捷栏、队伍胸甲）
## 执行者 = 参与者玩家 @s
##
clear @s
effect clear @s
function player:full_health
tag @s remove sunward.clicker
scoreboard players reset @s sunward.sel
scoreboard players reset @s sunward.trigger
gamemode adventure @s
function minecraft:sunward/player/team_chestplate
execute if entity @s[tag=sunward.def] in minecraft:overworld run tp @s -648 -46 39 0 0
execute if entity @s[tag=sunward.atk] in minecraft:overworld run tp @s -648 -46 138 180 0
execute if entity @s[tag=sunward.def] run function minecraft:sunward/items/give_def
execute if entity @s[tag=sunward.atk] run function minecraft:sunward/items/give_atk
