# 整场结束：标记胜者、按前 5 名发放派对积分并公布个人排名
scoreboard players set bowl.top temp -2147483648
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] run function minecraft:ballgame/bowls/over/find_top
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.win
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] if score @s bowl.score = bowl.top temp run tag @s add bowl.win
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.ranked
# 第 1 名：5 分（并列同名次各得 5 分）
scoreboard players set bowl.top temp -2147483648
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] run function minecraft:ballgame/bowls/over/find_top
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.rankpt
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] if score @s bowl.score = bowl.top temp run tag @s add bowl.rankpt
execute as @a[team=ballgame,tag=bowl.rankpt,tag=play.total] run function minecraft:small_games/total/win_score {score:5}
tag @a[team=ballgame,tag=bowl.rankpt] add bowl.ranked
# 第 2 名：4 分（并列同名次各得 4 分）
scoreboard players set bowl.top temp -2147483648
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] run function minecraft:ballgame/bowls/over/find_top
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.rankpt
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] if score @s bowl.score = bowl.top temp run tag @s add bowl.rankpt
execute as @a[team=ballgame,tag=bowl.rankpt,tag=play.total] run function minecraft:small_games/total/win_score {score:4}
tag @a[team=ballgame,tag=bowl.rankpt] add bowl.ranked
# 第 3 名：3 分（并列同名次各得 3 分）
scoreboard players set bowl.top temp -2147483648
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] run function minecraft:ballgame/bowls/over/find_top
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.rankpt
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] if score @s bowl.score = bowl.top temp run tag @s add bowl.rankpt
execute as @a[team=ballgame,tag=bowl.rankpt,tag=play.total] run function minecraft:small_games/total/win_score {score:3}
tag @a[team=ballgame,tag=bowl.rankpt] add bowl.ranked
# 第 4 名：2 分（并列同名次各得 2 分）
scoreboard players set bowl.top temp -2147483648
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] run function minecraft:ballgame/bowls/over/find_top
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.rankpt
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] if score @s bowl.score = bowl.top temp run tag @s add bowl.rankpt
execute as @a[team=ballgame,tag=bowl.rankpt,tag=play.total] run function minecraft:small_games/total/win_score {score:2}
tag @a[team=ballgame,tag=bowl.rankpt] add bowl.ranked
# 第 5 名：1 分（并列同名次各得 1 分）
scoreboard players set bowl.top temp -2147483648
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] run function minecraft:ballgame/bowls/over/find_top
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.rankpt
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=!bowl.ranked] if score @s bowl.score = bowl.top temp run tag @s add bowl.rankpt
execute as @a[team=ballgame,tag=bowl.rankpt,tag=play.total] run function minecraft:small_games/total/win_score {score:1}
tag @a[team=ballgame,tag=bowl.rankpt] add bowl.ranked
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.rankpt
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.ranked
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] run function minecraft:ballgame/bowls/over/rank_player
scoreboard players set bowl.playercount board 0
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] run scoreboard players add bowl.playercount board 1
tellraw @a[team=ballgame] ["\n\u00a76\u00a7l室内滚球 游戏结束！"]
title @a[team=ballgame] title ["\u00a76游戏结束"]
title @a[team=ballgame,tag=bowl.win] title ["\u00a76你赢了！"]
execute if entity @a[team=ballgame,tag=bowl.win] run title @a[team=ballgame,tag=!bowl.win] subtitle ["\u00a7e获胜者：",{"selector":"@a[team=ballgame,tag=bowl.win]"}]
tellraw @a[team=ballgame] ["\u00a76获胜者：",{"selector":"@a[team=ballgame,tag=bowl.win]"}]
scoreboard players set bowl.place board 1
function minecraft:ballgame/bowls/over/show_place
tellraw @a[team=ballgame] ["\u00a7e游戏结束，5 秒后返回大厅。"]
function minecraft:ballgame/bowls/over/all
