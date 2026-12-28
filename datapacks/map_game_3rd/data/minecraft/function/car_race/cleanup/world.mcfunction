##
## 赛车：清理场地内本游戏实体与掉落物，恢复起点/终点围墙（静态场景，不做 clone）
##
execute in parkourworld as @a[team=car.play] run ride @s dismount
execute in parkourworld run kill @e[tag=car.vehicle]
execute in parkourworld run kill @e[tag=car.visual]
execute in parkourworld run kill @e[type=item_display,tag=car.point]
execute in parkourworld run kill @e[type=item_display,tag=car.trap]
execute in parkourworld run kill @e[type=item_display,tag=car.bullet]
execute in parkourworld run kill @e[type=item,x=514,y=-64,z=-236,dx=255,dy=36,dz=255]
execute in parkourworld run fill 637 -58 -114 646 -56 -114 minecraft:oak_fence replace air
execute in parkourworld run fill 646 -56 -103 637 -58 -103 minecraft:stone_brick_wall replace air
