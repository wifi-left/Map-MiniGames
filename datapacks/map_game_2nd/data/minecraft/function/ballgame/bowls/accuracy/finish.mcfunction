# 准度赛全部完成：按距离排序并进入第 1 轮过渡
execute as @a[team=ballgame,scores={bowl.order=1..}] run function minecraft:ballgame/bowls/sort/rank
tellraw @a[team=ballgame] ["\u00a76\u00a7l准度赛结束！击球顺序（按距目标球由近到远）："]
execute as @a[team=ballgame,scores={bowl.order=1..}] run tellraw @a[team=ballgame] ["\u00a76第 ",{"score":{"name":"@s","objective":"bowl.order"},"color":"gold"},"\u00a76 位：",{"selector":"@s"}]
execute in overworld run kill @e[type=sulfur_cube,tag=bowl.target]
execute as @a[team=ballgame,scores={bowl.score=-2147483648..},gamemode=!spectator] run function minecraft:ballgame/bowls/player/to_spectator
tellraw @a[team=ballgame] ["\u00a7e第 1 轮将在 5 秒后开始。"]
scoreboard players set bowl.pending board 1
scoreboard players set bowl.timer board 100
scoreboard players set bowl.phase board 6
