# 计算单个玩家的名次（并列同分同名次，存于 bowl.dist）
scoreboard players operation bowl.rank.as temp = @s bowl.score
scoreboard players set bowl.rank.ar temp 1
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] run function minecraft:ballgame/bowls/over/rank_cmp
scoreboard players operation @s bowl.dist = bowl.rank.ar temp
