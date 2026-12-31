##
## 节日游戏：春节·红包雨 每秒补充
## 不主动清理现有掉落物（初始 Age=5400s，30 秒后原版自然消失）；
## 每秒统计场上 festival.drop 数量：少于固定上限 32 个时只补充 1 个（不递归/不批量补差值）
##
execute in minecraft:overworld store result score festival.drop.count board run execute if entity @e[type=item,tag=festival.drop]
execute if score festival.drop.count board matches 32.. run return 0
function minecraft:festival/redpacket/spawn_one
