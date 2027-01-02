# 清理仍在滚球队伍中的玩家标签、临时计分与滚球矛（不触碰已被移入 play.total 的玩家）
tag @a[team=ballgame] remove bowl.current
tag @a[team=ballgame] remove bowl.win
tag @a[team=ballgame] remove bowl.roundpt
tag @a[team=ballgame] remove bowl.ranknow
tag @a[team=ballgame] remove bowl.ranked
tag @a[team=ballgame] remove bowl.rankpt
execute as @a[team=ballgame] run clear @s *[custom_data~{bowl:1}]
scoreboard players reset @a[team=ballgame] bowl.score
scoreboard players reset @a[team=ballgame] bowl.pid
scoreboard players reset @a[team=ballgame] bowl.order
scoreboard players reset @a[team=ballgame] bowl.dist
scoreboard players reset * bowl.owner
