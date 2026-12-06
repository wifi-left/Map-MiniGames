##
## 密室杀手：手枪打在方块上的命中特效（在弹道落点）
## 执行位置为弹道当前点（在方块里），后退半格到方块表面
## playsound 最后一个参数 minVolume=0：超出音量范围就听不到
##
execute positioned ^ ^ ^-0.5 run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.1 12 normal @a
execute positioned ^ ^ ^-0.5 run particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.01 8 normal @a
execute positioned ^ ^ ^-0.5 run particle minecraft:dust{color:16776960,scale:0.7} ~ ~ ~ 0.1 0.1 0.1 0.05 10 normal @a
execute positioned ^ ^ ^-0.5 run particle minecraft:end_rod ~ ~ ~ 0.03 0.03 0.03 0.01 2 normal @a
execute positioned ^ ^ ^-0.5 run playsound minecraft:block.stone.hit player @a ~ ~ ~ 1 1.2 0
kill @e[tag=killer.gun.point]
tag @a remove killer.gun.hit
