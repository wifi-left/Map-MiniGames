##
## 幽匿潜行：在当前宝石点位置生成 1 颗宝石物品（执行者为宝石点标记）
##
summon minecraft:item ~ ~0.5 ~ {Tags:["sculk.gem","sculk.gem.spawned"],Item:{id:"minecraft:emerald",count:1,components:{"minecraft:custom_data":{sculk_gem:1b}}},PickupDelay:32767s,Age:-32768s,NoGravity:1b,Glowing:1b}
