##
## 采蜜大作战：掉落蜜脾（执行者为玩家）
##
execute store result score finder.drop.n board run clear @s minecraft:honeycomb 0
execute if score finder.drop.n board matches ..0 run return 0
clear @s minecraft:honeycomb
return run function minecraft:finder/collect/death/drop_comb_loop
