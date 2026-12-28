##
## 抢尾巴：持尾玩家的粒子尾迹（执行者为持尾玩家，位置已偏移到身后）
## 按玩家颜色（1..16，存于 state 计分项）输出对应颜色的 dust 粒子
##
execute if score @s state matches 1 run particle minecraft:dust{color:16777215,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 2 run particle minecraft:dust{color:16744448,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 3 run particle minecraft:dust{color:16711935,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 4 run particle minecraft:dust{color:5636095,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 5 run particle minecraft:dust{color:16777045,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 6 run particle minecraft:dust{color:5635925,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 7 run particle minecraft:dust{color:16733695,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 8 run particle minecraft:dust{color:11184810,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 9 run particle minecraft:dust{color:12632256,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 10 run particle minecraft:dust{color:65535,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 11 run particle minecraft:dust{color:11141290,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 12 run particle minecraft:dust{color:5592575,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 13 run particle minecraft:dust{color:11162880,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 14 run particle minecraft:dust{color:43520,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 15 run particle minecraft:dust{color:16733525,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
execute if score @s state matches 16 run particle minecraft:dust{color:4210752,scale:0.8} ~ ~1 ~ 0.05 0.05 0.05 0 1 normal
