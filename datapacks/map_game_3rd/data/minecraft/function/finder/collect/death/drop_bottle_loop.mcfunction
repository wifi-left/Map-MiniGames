##
## 采蜜大作战：逐个掉落蜂蜜瓶
##
execute if score finder.drop.n board matches ..0 run return 0
scoreboard players remove finder.drop.n board 1
execute at @s run summon minecraft:item ~ ~0.5 ~ {Tags:["finder.drop"],Item:{id:"minecraft:honey_bottle",count:1},PickupDelay:10s,Age:-32768s}
return run function minecraft:finder/collect/death/drop_bottle_loop
