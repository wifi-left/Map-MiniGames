# 第 3 轮后检查最高分是否并列
scoreboard players set bowl.top temp -2147483648
execute as @a[tag=bowl.player] run function minecraft:ballgame/bowls/over/find_top
scoreboard players set bowl.tiecount temp 0
execute as @a[tag=bowl.player] if score @s bowl.score = bowl.top temp run scoreboard players add bowl.tiecount temp 1
execute if score bowl.tiecount temp matches 1 run return run function minecraft:ballgame/bowls/over/start
tag @a[tag=bowl.player] remove bowl.inplay
execute as @a[tag=bowl.player] if score @s bowl.score = bowl.top temp run tag @s add bowl.inplay
# 加赛出场顺序按原击球顺序升序重排
execute as @a[tag=bowl.inplay] run scoreboard players operation @s bowl.dist = @s bowl.order
execute as @a[tag=bowl.inplay] run function minecraft:ballgame/bowls/sort/rank
tellraw @a[team=ballgame] ["\u00a76最高分并列，进入加赛！\u00a7e同分玩家每人 1 球，距目标球最近者获胜。"]
scoreboard players set bowl.pending board 2
scoreboard players set bowl.timer board 100
scoreboard players set bowl.phase board 6
