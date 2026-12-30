##
## 洞洞墙：掉落判定（数学边界）——执行者 = 存活玩家 @s
## 平台实际方块范围：x -729..-723（内部 [-729,-722)）、z 276..282（内部 [276,283)）、y 顶面 -53
## 玩家宽 0.6，允许中心最多外探 0.3 格（合法站在边缘方块上），超出支撑范围才判定掉落;边缘站位由加宽后的墙体判定处理
##
execute if score @s number matches 1.. run return 0
execute store result score hole.tmp.px100 temp run data get entity @s Pos[0] 100
execute store result score hole.tmp.py100 temp run data get entity @s Pos[1] 100
execute store result score hole.tmp.pz100 temp run data get entity @s Pos[2] 100
execute unless score hole.tmp.px100 temp matches -72930..-72170 run function minecraft:hole/hit
execute if score @s number matches 1.. run return 0
execute unless score hole.tmp.pz100 temp matches 27570..28330 run function minecraft:hole/hit
execute if score @s number matches 1.. run return 0
execute if score hole.tmp.py100 temp matches ..-5301 run function minecraft:hole/hit
