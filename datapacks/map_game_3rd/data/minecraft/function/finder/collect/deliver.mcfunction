##
## 采蜜大作战：交付全部携带蜂蜜并计分（执行者为玩家）
## 蜂蜜瓶 +1 分、蜜脾 +2 分；交付后自动补满工具
##
execute if entity @s[tag=finder.dead] run return 0

# 先统计数量，再清空并计分
execute store result score finder.deliver.b board run clear @s minecraft:honey_bottle 0
execute store result score finder.deliver.c board run clear @s minecraft:honeycomb 0
scoreboard players set finder.deliver.tmp board 2
scoreboard players operation finder.deliver.gain board = finder.deliver.c board
scoreboard players operation finder.deliver.gain board *= finder.deliver.tmp board
scoreboard players operation finder.deliver.gain board += finder.deliver.b board

clear @s minecraft:honey_bottle
clear @s minecraft:honeycomb
execute if score finder.deliver.gain board matches 1.. run scoreboard players operation @s finder.score += finder.deliver.gain board
execute if score finder.deliver.gain board matches ..0 run tellraw @s ["§e你未携带蜂蜜交付，已补满工具。"]
execute if score finder.deliver.gain board matches 1.. run tellraw @s ["§a已交付蜂蜜！本次获得 §e",{"score":{"name":"finder.deliver.gain","objective":"board"}}," 分§a（蜂蜜瓶 ",{"score":{"name":"finder.deliver.b","objective":"board"}}," 个 ×1，蜜脾 ",{"score":{"name":"finder.deliver.c","objective":"board"}}," 个 ×2）"]
execute if score finder.deliver.gain board matches 1.. run title @a[team=finder] actionbar [{"selector":"@s"}," §6交付了蜂蜜 §e+",{"score":{"name":"finder.deliver.gain","objective":"board"}},"§6分"]
execute if score finder.deliver.gain board matches 1.. at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.2 1
function minecraft:finder/collect/tools/refill
