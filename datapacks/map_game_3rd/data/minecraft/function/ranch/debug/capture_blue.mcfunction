##
## 兽圈争霸：直接捕获最近的未捕获怪物到蓝队（以玩家执行）
##
execute at @s as @e[tag=ranch.mob,tag=!ranch.mob.caught,sort=nearest,limit=1,distance=..100] run function minecraft:ranch/capture/blue
tellraw @s ["§a[兽圈争霸] 已尝试将最近的怪物捕获到蓝队（需处于阶段一且未达上限）。"]
