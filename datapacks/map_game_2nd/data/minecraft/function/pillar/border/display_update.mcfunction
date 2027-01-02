# 更新边界展示实体的位置与缩放/中心平移（所有坐标分数均为×100）
scoreboard players set c2 temp 2
# 当前边界宽（方块×100）：right-left
scoreboard players operation tmp.bw temp = pillar.border.r board
scoreboard players operation tmp.bw temp -= pillar.border.l board
# 中心 x/z（×100）
scoreboard players operation tmp.bcx temp = pillar.border.l board
scoreboard players operation tmp.bcx temp += pillar.border.r board
scoreboard players operation tmp.bcx temp /= c2 temp
scoreboard players operation tmp.bcz temp = pillar.border.zn board
scoreboard players operation tmp.bcz temp += pillar.border.zf board
scoreboard players operation tmp.bcz temp /= c2 temp
# 竖直墙面参数：底固定 y=-64，顶始终等于当前顶界 H，厚 0.25
scoreboard players set tmp.bt temp 25
scoreboard players operation tmp.bh temp = pillar.vert.h100 board
scoreboard players add tmp.bh temp 6400

# 中心平移所需半尺寸：halfWidth=width/2，halfHeight=height/2，halfThick=0.125
scoreboard players set tmp.neg temp -1
scoreboard players operation tmp.bwh temp = tmp.bw temp
scoreboard players operation tmp.bwh temp /= c2 temp
scoreboard players operation tmp.nwh temp = tmp.bwh temp
scoreboard players operation tmp.nwh temp *= tmp.neg temp
scoreboard players operation tmp.bhh temp = tmp.bh temp
scoreboard players operation tmp.bhh temp /= c2 temp
scoreboard players operation tmp.nhh temp = tmp.bhh temp
scoreboard players operation tmp.nhh temp *= tmp.neg temp
scoreboard players set tmp.pht temp 125
scoreboard players operation tmp.nht temp = tmp.pht temp
scoreboard players operation tmp.nht temp *= tmp.neg temp
scoreboard players set tmp.bcy temp -6400
scoreboard players operation tmp.bcy temp += tmp.bhh temp

# 西墙 x=left（yaw +90：局部 X→Z，中心平移 [-t/2, -h/2, +w/2]）
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] Pos[0] double 0.01 run scoreboard players get pillar.border.l board
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] Pos[1] double 0.01 run scoreboard players get tmp.bcy temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] Pos[2] double 0.01 run scoreboard players get tmp.bcz temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] transformation.scale[0] float 0.01 run scoreboard players get tmp.bw temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] transformation.scale[1] float 0.01 run scoreboard players get tmp.bh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] transformation.scale[2] float 0.01 run scoreboard players get tmp.bt temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] transformation.translation[0] double 0.001 run scoreboard players get tmp.nht temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] transformation.translation[1] double 0.01 run scoreboard players get tmp.nhh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.west,limit=1] transformation.translation[2] double 0.01 run scoreboard players get tmp.bwh temp

# 东墙 x=right（yaw -90：中心平移 [+t/2, -h/2, -w/2]）
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] Pos[0] double 0.01 run scoreboard players get pillar.border.r board
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] Pos[1] double 0.01 run scoreboard players get tmp.bcy temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] Pos[2] double 0.01 run scoreboard players get tmp.bcz temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] transformation.scale[0] float 0.01 run scoreboard players get tmp.bw temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] transformation.scale[1] float 0.01 run scoreboard players get tmp.bh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] transformation.scale[2] float 0.01 run scoreboard players get tmp.bt temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] transformation.translation[0] double 0.001 run scoreboard players get tmp.pht temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] transformation.translation[1] double 0.01 run scoreboard players get tmp.nhh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.east,limit=1] transformation.translation[2] double 0.01 run scoreboard players get tmp.nwh temp

# 北墙 z=zmin（无旋转：中心平移 [-w/2, -h/2, -t/2]）
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] Pos[0] double 0.01 run scoreboard players get tmp.bcx temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] Pos[1] double 0.01 run scoreboard players get tmp.bcy temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] Pos[2] double 0.01 run scoreboard players get pillar.border.zn board
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] transformation.scale[0] float 0.01 run scoreboard players get tmp.bw temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] transformation.scale[1] float 0.01 run scoreboard players get tmp.bh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] transformation.scale[2] float 0.01 run scoreboard players get tmp.bt temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] transformation.translation[0] double 0.01 run scoreboard players get tmp.nwh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] transformation.translation[1] double 0.01 run scoreboard players get tmp.nhh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.north,limit=1] transformation.translation[2] double 0.001 run scoreboard players get tmp.nht temp

# 南墙 z=zmax（yaw 180：中心平移 [+w/2, -h/2, +t/2]）
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] Pos[0] double 0.01 run scoreboard players get tmp.bcx temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] Pos[1] double 0.01 run scoreboard players get tmp.bcy temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] Pos[2] double 0.01 run scoreboard players get pillar.border.zf board
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] transformation.scale[0] float 0.01 run scoreboard players get tmp.bw temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] transformation.scale[1] float 0.01 run scoreboard players get tmp.bh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] transformation.scale[2] float 0.01 run scoreboard players get tmp.bt temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] transformation.translation[0] double 0.01 run scoreboard players get tmp.bwh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] transformation.translation[1] double 0.01 run scoreboard players get tmp.nhh temp
execute store result entity @e[type=minecraft:block_display,tag=pillar.border.display.south,limit=1] transformation.translation[2] double 0.001 run scoreboard players get tmp.pht temp

# 顶面仅在竖直缩圈阶段（phase 4..5）显示于当前顶界 H（水平阶段保持隐藏；x+90°：中心平移 [-w/2, +t/2, -w/2]）
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] Pos[0] double 0.01 run scoreboard players get tmp.bcx temp
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] Pos[1] double 0.01 run scoreboard players get pillar.vert.h100 board
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] Pos[2] double 0.01 run scoreboard players get tmp.bcz temp
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] transformation.scale[0] float 0.01 run scoreboard players get tmp.bw temp
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] transformation.scale[1] float 0.01 run scoreboard players get tmp.bw temp
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] transformation.scale[2] float 0.01 run scoreboard players get tmp.bt temp
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] transformation.translation[0] double 0.01 run scoreboard players get tmp.nwh temp
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] transformation.translation[1] double 0.001 run scoreboard players get tmp.pht temp
execute if score pillar.phase board matches 4..5 store result entity @e[type=minecraft:block_display,tag=pillar.border.display.top,limit=1] transformation.translation[2] double 0.01 run scoreboard players get tmp.nwh temp
