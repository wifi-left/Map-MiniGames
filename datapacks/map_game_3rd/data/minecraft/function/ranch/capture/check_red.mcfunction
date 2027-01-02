##
## 兽圈争霸：红方捕获区判定（直接判定脚下方块 ~ ~-1 ~）
##
execute as @e[tag=ranch.mob,tag=!ranch.mob.caught] at @s if block ~ ~-1 ~ minecraft:gold_block run function minecraft:ranch/capture/red
execute as @a[team=ranch.red,tag=!ranch.dead,tag=!ranch.protect,gamemode=adventure] at @s if block ~ ~-1 ~ minecraft:gold_block run function minecraft:ranch/combat/knockdown
execute as @a[team=ranch.blue,tag=!ranch.dead,tag=!ranch.protect,gamemode=adventure] at @s if block ~ ~-1 ~ minecraft:gold_block run function minecraft:ranch/combat/knockdown
