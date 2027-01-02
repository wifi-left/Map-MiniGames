# 蹴鞠：箭命中墙（非空气方块）按足球规则传给最近需要球权的队伍最近玩家（执行者=箭矢）
kill @e[type=marker,tag=cuju.arrow.trail]
tag @a[team=ballgame] remove cuju.shooter
scoreboard players set cuju.passed board 0
tag @a[team=ballgame] remove cuju.pass.target
# 最后触球方为 A（1）→ 传给 B（红队）最近玩家
execute if score cuju.lastteam board matches 1 as @a[team=ballgame,gamemode=adventure,tag=ball.teamb,sort=nearest,limit=1] run tag @s add cuju.pass.target
# 最后触球方为 B（2）→ 传给 A（蓝队）最近玩家
execute if score cuju.lastteam board matches 2 as @a[team=ballgame,gamemode=adventure,tag=ball.teama,sort=nearest,limit=1] run tag @s add cuju.pass.target
# 无法判断归属时回退到最近玩家
execute unless entity @a[team=ballgame,tag=cuju.pass.target] as @a[team=ballgame,gamemode=adventure,sort=nearest,limit=1] run tag @s add cuju.pass.target
execute if entity @a[team=ballgame,tag=cuju.pass.target] run scoreboard players set cuju.passed board 1
execute if score cuju.passed board matches 1 as @a[team=ballgame,tag=cuju.pass.target,limit=1] at @s run function minecraft:ballgame/cuju/arrow/pass_target
execute if score cuju.passed board matches 1 run kill @s
execute if score cuju.passed board matches 0 run return run function minecraft:ballgame/cuju/arrow/land_ball
tag @a[team=ballgame] remove cuju.pass.target
scoreboard players set cuju.passed board 0