# 按 bowl.dist 升序、同距按 bowl.pid 升序重排 bowl.order（执行者为一号玩家）
scoreboard players operation bowl.sort.apid temp = @s bowl.pid
scoreboard players operation bowl.sort.adist temp = @s bowl.dist
scoreboard players set bowl.sort.arank temp 1
execute as @a[team=ballgame,scores={bowl.order=1..}] run function minecraft:ballgame/bowls/sort/better
execute as @a[team=ballgame,scores={bowl.order=1..}] if score @s bowl.pid = bowl.sort.apid temp run scoreboard players operation @s bowl.order = bowl.sort.arank temp
