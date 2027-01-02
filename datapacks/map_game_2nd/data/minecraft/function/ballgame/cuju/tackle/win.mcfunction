# 蹴鞠：抢断成功，球权归最后攻击者（执行者=原持球者）
tellraw @a[team=ballgame] ["\u00a7c持球权被 \u00a7e",{"selector":"@a[team=ballgame,tag=cuju.tackle.last,limit=1]"},"\u00a7c 抢断！"]
tag @s remove cuju.holder
function minecraft:ballgame/cuju/bow/clear
execute as @a[team=ballgame,tag=cuju.tackle.last,limit=1] run title @s title ["\u00a76抢断成功！"]
execute as @a[team=ballgame,tag=cuju.tackle.last,limit=1] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
execute as @a[team=ballgame,tag=cuju.tackle.last,limit=1] at @s run function minecraft:ballgame/cuju/player/give_ball
scoreboard players set cuju.tackle board 0
tag @a[team=ballgame] remove cuju.tackle.victim
tag @a[team=ballgame] remove cuju.tackle.last
