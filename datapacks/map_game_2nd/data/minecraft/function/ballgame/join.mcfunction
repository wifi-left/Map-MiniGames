##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"ballgame",join:"function ballgame/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0
team join ballgame @s
tag @s remove ball.teama
tag @s remove ball.teamb
# 蹴鞠：中途加入者清除持球/抢断临时标签
tag @s remove cuju.holder
tag @s remove cuju.hit.atk
tag @s remove cuju.shooter
tag @s remove cuju.tackle.last
tag @s remove cuju.tackle.victim
tag @s remove cuju.pass.target
# 室内滚球：中途加入/跨局残留清理（避免旧编号/顺序/得分被当作本场参赛数据）
tag @s remove bowl.current
tag @s remove bowl.win
tag @s remove bowl.roundpt
tag @s remove bowl.ranknow
tag @s remove bowl.rankpt
tag @s remove bowl.ranked
scoreboard players reset @s bowl.score
scoreboard players reset @s bowl.pid
scoreboard players reset @s bowl.order
scoreboard players reset @s bowl.dist
xp set @s 0 levels
xp set @s 0 points
clear @s
effect clear @s
# 游戏已开始：直接进入旁观，不再执行等待大厅传送与发标题
execute if score ballgame.state state matches 1.. run return run function minecraft:ballgame/spec
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," 加入了 \u00a76球类游戏"]
title @s title ["\u00a7e球类游戏"]
title @s subtitle ["Ball Games"]
execute in overworld run tp @s 783 -31 -173 0 0
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
effect give @s instant_health 2 25 true

execute as @s[tag=GLOBAL.SPEC] run function player:spec_mode/tip
# tellraw @s ["\n\u00a7c仍在制作，敬请期待。\n"]
