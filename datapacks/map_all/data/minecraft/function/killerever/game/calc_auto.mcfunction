##
## 密室杀手：自动计算杀手/侦探对数
## 规则：ceil(人数 / 10)，最少 1，最多 4，且不超过 floor(人数 / 2)
##
scoreboard players operation killer.n board = play.killer tick
scoreboard players add killer.n board 9
scoreboard players set 10 board 10
scoreboard players operation killer.n board /= 10 board
execute if score killer.n board matches ..0 run scoreboard players set killer.n board 1
execute if score killer.n board matches 5.. run scoreboard players set killer.n board 4

scoreboard players operation killer.n.max board = play.killer tick
scoreboard players set 2 board 2
scoreboard players operation killer.n.max board /= 2 board
execute if score killer.n.max board matches ..0 run scoreboard players set killer.n.max board 1
execute if score killer.n board > killer.n.max board run scoreboard players operation killer.n board = killer.n.max board
