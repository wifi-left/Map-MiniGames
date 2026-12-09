##
## 躲猫猫：把本局得分 hide.award 发给玩家（每人一次）
## 以玩家为 @s 执行；只有 play.total 玩家会计入总分
##
execute unless entity @s[tag=play.total] run return 0
execute if score @s hide.award matches 1 run function minecraft:small_games/total/win_score {score:1}
execute if score @s hide.award matches 2 run function minecraft:small_games/total/win_score {score:2}
execute if score @s hide.award matches 3 run function minecraft:small_games/total/win_score {score:3}
execute if score @s hide.award matches 4 run function minecraft:small_games/total/win_score {score:4}
execute if score @s hide.award matches ..0 run tellraw @s [{"text":"\n[躲猫猫] 本局获得 0 分。\n","color":"gray"}]
