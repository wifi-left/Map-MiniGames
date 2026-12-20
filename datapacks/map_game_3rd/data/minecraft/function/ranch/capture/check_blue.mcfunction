##
## 兽圈争霸：蓝方捕获区判定（直接判定脚下方块 ~ ~-1 ~）
##
execute as @e[tag=ranch.mob,tag=!ranch.mob.caught] at @s if block ~ ~-1 ~ minecraft:emerald_block run function minecraft:ranch/capture/blue
execute as @a[tag=ranch.play,tag=!ranch.dead,tag=!ranch.protect,gamemode=adventure] at @s if block ~ ~-1 ~ minecraft:emerald_block run function minecraft:ranch/combat/knockdown
