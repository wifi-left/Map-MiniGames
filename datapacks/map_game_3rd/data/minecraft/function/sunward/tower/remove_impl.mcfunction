##
## 阳光守卫战：拆除装置（不返还资源；执行者 = 装置 marker @s）
##
execute at @s run kill @e[type=item_display,tag=sunward.device.disp,distance=..3]
execute at @s run kill @e[type=text_display,tag=sunward.device.txt,distance=..3]
execute at @s run particle minecraft:poof ~ ~0.8 ~ 0.4 0.4 0.4 0.02 8 normal
tellraw @a[team=sunward,tag=sunward.def] ["§7一座装置已被拆除（不返还资源）。"]
kill @s
