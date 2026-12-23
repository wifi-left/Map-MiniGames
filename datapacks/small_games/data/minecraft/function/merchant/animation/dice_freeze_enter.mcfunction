## 商贾传奇：定格阶段开始（第 41 tick）
scoreboard players operation merchant.roll.show board = merchant.jump.step board
title @a[tag=play.total] times 0 15 5
title @a[tag=play.total] title ["§6§l定 格 ！"]
title @a[tag=play.total] subtitle [{text:"最终点数 ",color:white},{text:"[",color:gold,bold:true},{score:{name:"merchant.jump.step",objective:"board"},color:yellow,bold:true},{text:"]",color:gold,bold:true}]
execute at @e[type=item_display,tag=merchant.dice,limit=1] run particle minecraft:totem_of_undying ~ ~0.2 ~ 0.35 0.35 0.35 0.15 30 normal
execute at @e[type=item_display,tag=merchant.dice,limit=1] run particle minecraft:flame ~ ~0.2 ~ 0.25 0.25 0.25 0.05 20 normal
execute at @e[type=item_display,tag=merchant.dice,limit=1] run playsound minecraft:entity.player.levelup player @a[tag=play.total] ~ ~ ~ 1 1.5 1
