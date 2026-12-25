##
## 采蜜大作战：清理世界内本游戏实体与掉落物（静态场地方块不变）
##
execute in minecraft:overworld run kill @e[type=bee,tag=finder.bee]
execute in minecraft:overworld run kill @e[type=bee,x=20,y=-45,z=519,dx=128,dy=30,dz=142]
execute in minecraft:overworld run kill @e[type=item,x=20,y=-45,z=519,dx=128,dy=30,dz=142]
execute in minecraft:overworld run kill @e[type=item,tag=finder.drop]
execute in minecraft:overworld run kill @e[type=interaction,tag=finder.collect.tool]
execute in minecraft:overworld run kill @e[type=text_display,tag=finder.collect.tool.label]
execute in minecraft:overworld run kill @e[type=interaction,tag=finder.collect.deliver]
execute in minecraft:overworld run kill @e[type=text_display,tag=finder.collect.deliver.label]
