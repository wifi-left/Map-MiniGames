##
## 拆弹达人：前5名计分（5/4/3/2/1），同分者并列同名次。
## 改自原“只奖第1名”逻辑；第6名及以后不计分。
##
tag @a remove bomb.ranked
tag @a remove bomb.win
# 第1名
tag @a remove bomb.win
scoreboard players reset bomb.best board
execute as @a[team=boom,tag=!bomb.ranked] run scoreboard players operation bomb.best board > @s bomb.score
execute as @a[team=boom,tag=!bomb.ranked] if score @s bomb.score = bomb.best board run tag @s add bomb.win

execute as @a[team=boom,tag=bomb.win,tag=play.total] run function minecraft:small_games/total/win_score {score:5}

execute as @a[team=boom,tag=bomb.win] run title @a[team=boom,tag=bomb.win] title ["\u00a76You Win"]
execute as @a[team=boom,tag=bomb.win] run title @a[team=boom,tag=bomb.win] subtitle ["\u00a7a你获得了这把比赛的胜利！"]
execute as @a[team=boom,tag=bomb.win] run title @a[team=boom,tag=!bomb.win] title ["\u00a7c游戏结束"]
execute as @a[team=boom,tag=bomb.win] run title @a[team=boom,tag=!bomb.win] subtitle ["\u00a76获胜者：",{"selector": "@a[team=boom,tag=bomb.win]"}]
execute as @a[team=boom,tag=bomb.win] run tellraw @a[team=boom] ["\u00a72\u00a7l[拆弹达人] \u00a76游戏结束。获胜者：",{"selector":"@a[team=boom,tag=bomb.win]"}]
tag @a[tag=bomb.win] add bomb.ranked
tag @a[tag=bomb.win] remove bomb.win

# 第二名
tag @a remove bomb.win
scoreboard players reset bomb.best board
execute as @a[team=boom,tag=!bomb.ranked] run scoreboard players operation bomb.best board > @s bomb.score
execute as @a[team=boom,tag=!bomb.ranked] if score @s bomb.score = bomb.best board run tag @s add bomb.win
execute as @a[team=boom,tag=bomb.win,tag=play.total] run function minecraft:small_games/total/win_score {score:4}
execute if entity @a[tag=bomb.win] run tellraw @a[team=boom] ["\u00a76 - 第二名：",{"selector":"@a[team=boom,tag=bomb.win]"}]
execute as @a[tag=bomb.win] run title @s title ["\u00a7b你获得了第二名！"]
tag @a[tag=bomb.win] add bomb.ranked
tag @a[tag=bomb.win] remove bomb.win

# 第三名
tag @a remove bomb.win
scoreboard players reset bomb.best board
execute as @a[team=boom,tag=!bomb.ranked] run scoreboard players operation bomb.best board > @s bomb.score
execute as @a[team=boom,tag=!bomb.ranked] if score @s bomb.score = bomb.best board run tag @s add bomb.win
execute as @a[team=boom,tag=bomb.win,tag=play.total] run function minecraft:small_games/total/win_score {score:3}
execute if entity @a[tag=bomb.win] run tellraw @a[team=boom] ["\u00a76 - 第三名：",{"selector":"@a[team=boom,tag=bomb.win]"}]
execute as @a[tag=bomb.win] run title @s title ["\u00a7d你获得了第三名！"]
tag @a[tag=bomb.win] add bomb.ranked
tag @a[tag=bomb.win] remove bomb.win

# 第四名
tag @a remove bomb.win
scoreboard players reset bomb.best board
execute as @a[team=boom,tag=!bomb.ranked] run scoreboard players operation bomb.best board > @s bomb.score
execute as @a[team=boom,tag=!bomb.ranked] if score @s bomb.score = bomb.best board run tag @s add bomb.win
execute as @a[team=boom,tag=bomb.win,tag=play.total] run function minecraft:small_games/total/win_score {score:2}
execute if entity @a[tag=bomb.win] run tellraw @a[team=boom] ["\u00a76 - 第四名：",{"selector":"@a[team=boom,tag=bomb.win]"}]
execute as @a[tag=bomb.win] run title @s title ["\u00a7f你获得了第四名！"]
tag @a[tag=bomb.win] add bomb.ranked
tag @a[tag=bomb.win] remove bomb.win

# 第五名
tag @a remove bomb.win
scoreboard players reset bomb.best board
execute as @a[team=boom,tag=!bomb.ranked] run scoreboard players operation bomb.best board > @s bomb.score
execute as @a[team=boom,tag=!bomb.ranked] if score @s bomb.score = bomb.best board run tag @s add bomb.win
execute as @a[team=boom,tag=bomb.win,tag=play.total] run function minecraft:small_games/total/win_score {score:1}
execute if entity @a[tag=bomb.win] run tellraw @a[team=boom] ["\u00a76 - 第五名：",{"selector":"@a[team=boom,tag=bomb.win]"}]
execute as @a[tag=bomb.win] run title @s title ["\u00a77你获得了第五名！"]
tag @a[tag=bomb.win] add bomb.ranked
tag @a[tag=bomb.win] remove bomb.win

execute as @a[team=boom] at @s run tellraw @s ["\u00a7a本次游戏你的总分数：",{"score":{"name":"@s","objective":"bomb.score"},"color":"gold"}]
tag @a remove bomb.ranked
tag @a remove bomb.win
