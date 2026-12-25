##
## 采蜜大作战：把玩家携带的蜂蜜瓶与蜜脾逐个掉落到地面（执行者为玩家）
##
execute store result score finder.drop.n board run clear @s minecraft:honey_bottle 0
execute if score finder.drop.n board matches ..0 run return run function minecraft:finder/collect/death/drop_comb
clear @s minecraft:honey_bottle
execute if score finder.drop.n board matches 1.. run function minecraft:finder/collect/death/drop_bottle_loop
return run function minecraft:finder/collect/death/drop_comb
