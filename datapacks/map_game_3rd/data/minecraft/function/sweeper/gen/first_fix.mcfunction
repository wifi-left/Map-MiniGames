
##
## 方块扫雷：首次揭开保护（执行者为被点击格子，位置=格子中心）
## 将点击格周围 3×3 内的雷移除并随机移到 3×3 之外的其他安全格，保证首格为 0 并触发扩散。
##
scoreboard players set sweeper.fix.need board 0
execute store result score sweeper.fix.need board run execute if entity @e[tag=sweeper.cell,tag=sweeper.mine,distance=..1.5]
execute if score sweeper.fix.need board matches ..0 run return 0

# 移除 3×3 范围内的雷
execute at @s as @e[tag=sweeper.cell,tag=sweeper.mine,distance=..1.5] run tag @s remove sweeper.mine

# 选取 3×3 范围外的安全格作为候选
tag @e[tag=sweeper.cell,tag=!sweeper.mine] add sweeper.cand
execute at @s as @e[tag=sweeper.cell,tag=sweeper.cand,distance=..1.5] run tag @s remove sweeper.cand
function minecraft:sweeper/gen/fix_place
tag @e[tag=sweeper.cand] remove sweeper.cand
