##
## 幽匿潜行：按携带数量在当前玩家位置逐个掉落宝石
##
execute if score @s sculk.gems matches ..0 run return 0
scoreboard players remove @s sculk.gems 1
execute at @s run summon minecraft:item ~ ~0.5 ~ {Tags:["sculk.gem","sculk.gem.drop"],Item:{id:"minecraft:emerald",count:1,components:{"minecraft:custom_data":{sculk_gem:1b}}},PickupDelay:32767s,Age:-32768s,Glowing:1b}
return run function minecraft:sculk/death/drop_loop
