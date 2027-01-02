# 检测单个存活玩家是否在当前安全区外（执行者=玩家）
scoreboard players set tmp.out temp 0
execute store result score tmp.x temp run data get entity @s Pos[0] 100
execute store result score tmp.y temp run data get entity @s Pos[1] 100
execute store result score tmp.z temp run data get entity @s Pos[2] 100

execute if score tmp.x temp <= pillar.border.l board run scoreboard players set tmp.out temp 1
execute if score tmp.x temp >= pillar.border.r board run scoreboard players set tmp.out temp 1
execute if score tmp.z temp <= pillar.border.zn board run scoreboard players set tmp.out temp 1
execute if score tmp.z temp >= pillar.border.zf board run scoreboard players set tmp.out temp 1

# 竖直缩圈阶段（phase 4/5）：脚部 y 高于顶界 H 也算界外
execute if score pillar.phase board matches 4..5 if score tmp.y temp > pillar.vert.h100 board run scoreboard players set tmp.out temp 1

execute if score tmp.out temp matches 1 run tag @s add pillar.border.outside
