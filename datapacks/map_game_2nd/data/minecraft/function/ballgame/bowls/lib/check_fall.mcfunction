# 球掉出地图检测：Y 低于 -61 时打上 bowl.fallen 标记
scoreboard players set bowl.tmp.y temp 0
execute store result score bowl.tmp.y temp run data get entity @s Pos[1] 100
scoreboard players set bowl.tmp.ymin temp -6100
execute if score bowl.tmp.y temp < bowl.tmp.ymin temp run tag @s add bowl.fallen
