##
## 高尔夫游戏：前5名计分（5/4/3/2/1），同分者并列同名次。
## 改自原“只奖第1名”逻辑；第6名及以后不计分。
##
tag @a remove golf.ranked
tag @a remove golf.win
# 第1名
tag @a remove golf.win
scoreboard players reset golf.best board
execute as @a[team=golf,tag=!golf.ranked] run scoreboard players operation golf.best board > @s golf.score
execute as @a[team=golf,tag=!golf.ranked] if score @s golf.score = golf.best board run tag @s add golf.win

execute as @a[team=golf,tag=golf.win,tag=play.total] run function minecraft:small_games/total/win_score {score:5}

execute as @a[team=golf,tag=golf.win] run title @a[team=golf,tag=golf.win] title ["\u00a76You Win"]
execute as @a[team=golf,tag=golf.win] run title @a[team=golf,tag=golf.win] subtitle ["\u00a7a你获得了这把比赛的胜利！"]
execute as @a[team=golf,tag=golf.win] run title @a[team=golf,tag=!golf.win] title ["\u00a7c游戏结束"]
execute as @a[team=golf,tag=golf.win] run title @a[team=golf,tag=!golf.win] subtitle ["\u00a76获胜者：",{"selector": "@a[team=golf,tag=golf.win]"}]
execute as @a[team=golf,tag=golf.win] run tellraw @a[team=golf] ["\u00a72\u00a7l[GOLF] \u00a76游戏结束。获胜者：",{"selector":"@a[team=golf,tag=golf.win]"}]
tag @a[tag=golf.win] add golf.ranked
tag @a[tag=golf.win] remove golf.win

# 第二名
tag @a remove golf.win
scoreboard players reset golf.best board
execute as @a[team=golf,tag=!golf.ranked] run scoreboard players operation golf.best board > @s golf.score
execute as @a[team=golf,tag=!golf.ranked] if score @s golf.score = golf.best board run tag @s add golf.win
execute as @a[team=golf,tag=golf.win,tag=play.total] run function minecraft:small_games/total/win_score {score:4}
execute if entity @a[tag=golf.win] run tellraw @a[team=golf] ["\u00a76 - 第二名：",{"selector":"@a[team=golf,tag=golf.win]"}]
execute as @a[tag=golf.win] run title @s title ["\u00a7b你获得了第二名！"]
tag @a[tag=golf.win] add golf.ranked
tag @a[tag=golf.win] remove golf.win

# 第三名
tag @a remove golf.win
scoreboard players reset golf.best board
execute as @a[team=golf,tag=!golf.ranked] run scoreboard players operation golf.best board > @s golf.score
execute as @a[team=golf,tag=!golf.ranked] if score @s golf.score = golf.best board run tag @s add golf.win
execute as @a[team=golf,tag=golf.win,tag=play.total] run function minecraft:small_games/total/win_score {score:3}
execute if entity @a[tag=golf.win] run tellraw @a[team=golf] ["\u00a76 - 第三名：",{"selector":"@a[team=golf,tag=golf.win]"}]
execute as @a[tag=golf.win] run title @s title ["\u00a7d你获得了第三名！"]
tag @a[tag=golf.win] add golf.ranked
tag @a[tag=golf.win] remove golf.win

# 第四名
tag @a remove golf.win
scoreboard players reset golf.best board
execute as @a[team=golf,tag=!golf.ranked] run scoreboard players operation golf.best board > @s golf.score
execute as @a[team=golf,tag=!golf.ranked] if score @s golf.score = golf.best board run tag @s add golf.win
execute as @a[team=golf,tag=golf.win,tag=play.total] run function minecraft:small_games/total/win_score {score:2}
execute if entity @a[tag=golf.win] run tellraw @a[team=golf] ["\u00a76 - 第四名：",{"selector":"@a[team=golf,tag=golf.win]"}]
execute as @a[tag=golf.win] run title @s title ["\u00a7f你获得了第四名！"]
tag @a[tag=golf.win] add golf.ranked
tag @a[tag=golf.win] remove golf.win

# 第五名
tag @a remove golf.win
scoreboard players reset golf.best board
execute as @a[team=golf,tag=!golf.ranked] run scoreboard players operation golf.best board > @s golf.score
execute as @a[team=golf,tag=!golf.ranked] if score @s golf.score = golf.best board run tag @s add golf.win
execute as @a[team=golf,tag=golf.win,tag=play.total] run function minecraft:small_games/total/win_score {score:1}
execute if entity @a[tag=golf.win] run tellraw @a[team=golf] ["\u00a76 - 第五名：",{"selector":"@a[team=golf,tag=golf.win]"}]
execute as @a[tag=golf.win] run title @s title ["\u00a77你获得了第五名！"]
tag @a[tag=golf.win] add golf.ranked
tag @a[tag=golf.win] remove golf.win

execute as @a[team=golf] at @s run tellraw @s ["\u00a7a本次游戏你的总分数：",{"score":{"name":"@s","objective":"golf.score"},"color":"gold"}]
tag @a remove golf.ranked
tag @a remove golf.win
