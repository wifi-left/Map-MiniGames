##
## 盲盒拍卖会：生成本轮盲盒（类别真实，稀有度标签按 55% / 30% / 15% 决定是否错误包装）
##
execute if data storage auction:state forced run return run function minecraft:auction/round/apply_forced

# 类别：0..4（真实线索）；标签稀有度：0..4；物品序号：0..2；错误包装判定：0..99
execute store result score auction.cat board run random value 0..4
execute store result score auction.label board run random value 0..4
execute store result score auction.idx3 board run random value 0..2
execute store result score auction.misroll board run random value 0..99

# 默认：实际稀有度 = 标签稀有度，不错误包装
scoreboard players operation auction.actual board = auction.label board
scoreboard players set auction.miswrap board 0

# 55%（0..54）保持正确；30%（55..84）相邻档；15%（85..99）其他任意档
execute if score auction.misroll board matches 55..84 run function minecraft:auction/round/wrap_adjacent
execute if score auction.misroll board matches 85.. run function minecraft:auction/round/wrap_random

function minecraft:auction/round/select_from_scores
