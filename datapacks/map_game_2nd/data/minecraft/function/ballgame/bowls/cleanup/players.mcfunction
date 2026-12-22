# 清理玩家标签、临时计分与滚球矛
tag @a remove bowl.player
tag @a remove bowl.inplay
tag @a remove bowl.current
tag @a remove bowl.win
tag @a remove bowl.roundpt
tag @a remove bowl.ranknow
tag @a remove bowl.ranked
tag @a remove bowl.rankpt
execute as @a[team=ballgame] run clear @s *[custom_data~{bowl:1}]
scoreboard players reset * bowl.score
scoreboard players reset * bowl.pid
scoreboard players reset * bowl.order
scoreboard players reset * bowl.dist
scoreboard players reset * bowl.owner
