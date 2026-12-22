# 蹴鞠：仅 y >= -45 的自由球给朝场地中心的水平 motion（不修改 y，让其自然落回地面）
execute store result score cuju.by board run data get entity @s Pos[1] 100
execute if score cuju.by board matches -4500.. run function minecraft:ballgame/cuju/ball/high_push_apply