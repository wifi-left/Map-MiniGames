## 商贾传奇：按当前随机池总数计算“至少玩过一半”阈值 max(1, floor(N/2))
scoreboard players set merchant.cycle.two board 2
scoreboard players set merchant.cycle.halfneed board 0
execute store result score merchant.cycle.total board run data get storage minecraft:temp random_games.total
scoreboard players operation merchant.cycle.halfneed board = merchant.cycle.total board
scoreboard players operation merchant.cycle.halfneed board /= merchant.cycle.two board
execute if score merchant.cycle.halfneed board matches ..0 run scoreboard players set merchant.cycle.halfneed board 1
