##
## 掉落：初始化一名本场玩家（分配 play 标签、出生点轮换初值、头饰与旁观位置）
##
tag @s add platform_drop.play
tag @s remove platform_drop.rank.cur
tag @s remove platform_drop.disp.done
tag @s remove platform_drop.disp.pick
scoreboard players add platform_drop.pcount board 1
scoreboard players set @s platform_drop.score 0
scoreboard players reset @s platform_drop.rank

# 初始出生点 = (颜色 - 1) 对 8 取模，让同场玩家分散到 8 个顶部出生点
scoreboard players operation @s platform_drop.spawn = @s platform_drop.color
scoreboard players remove @s platform_drop.spawn 1
execute if score @s platform_drop.spawn matches 8.. run scoreboard players remove @s platform_drop.spawn 8

gamemode spectator @s
clear @s
item replace entity @s armor.head with air
effect clear @s
function player:full_health
function minecraft:platform_drop/color/apply_head
execute in minecraft:overworld run tp @s -367 10 365 0 90
execute in minecraft:overworld run spawnpoint @s -367 21 365 0 0
