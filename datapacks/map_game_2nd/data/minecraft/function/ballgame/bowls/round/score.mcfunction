# 本轮计分：有效球中距目标球最近球的所属玩家得 1 分（同距并列各得 1 分）
tag @a[team=ballgame,scores={bowl.score=-2147483648..}] remove bowl.roundpt
scoreboard players set bowl.sc.tx temp 0
scoreboard players set bowl.sc.tz temp 0
execute store result score bowl.sc.tx temp run data get entity @e[type=sulfur_cube,tag=bowl.target,limit=1] Pos[0] 100
execute store result score bowl.sc.tz temp run data get entity @e[type=sulfur_cube,tag=bowl.target,limit=1] Pos[2] 100
execute as @e[type=sulfur_cube,tag=bowl.ball] run function minecraft:ballgame/bowls/round/score_ball
scoreboard players set bowl.sc.best temp 2147483647
execute as @e[type=sulfur_cube,tag=bowl.ball] run function minecraft:ballgame/bowls/round/find_best
scoreboard players set bowl.sc.max temp 2147483647
execute if entity @e[type=sulfur_cube,tag=bowl.ball] if score bowl.sc.best temp < bowl.sc.max temp as @e[type=sulfur_cube,tag=bowl.ball] if score @s bowl.dist = bowl.sc.best temp run function minecraft:ballgame/bowls/round/score_owner
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},tag=bowl.roundpt] run function minecraft:ballgame/bowls/round/award
execute if entity @a[team=ballgame,tag=bowl.roundpt] run tellraw @a[team=ballgame] ["\u00a76本轮得分者：",{"selector":"@a[team=ballgame,tag=bowl.roundpt]"}]
execute unless entity @a[team=ballgame,tag=bowl.roundpt] run tellraw @a[team=ballgame] ["\u00a77本轮没有有效球，无人得分。"]
execute as @a[team=ballgame,scores={bowl.score=-2147483648..}] run tellraw @a[team=ballgame] ["\u00a76 - ",{"selector":"@s"},"\u00a7e：",{"score":{"name":"@s","objective":"bowl.score"},"color":"aqua"},"\u00a7e分"]
