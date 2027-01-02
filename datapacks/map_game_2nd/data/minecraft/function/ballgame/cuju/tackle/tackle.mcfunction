# 蹴鞠：敌方近战命中持球者累计抢断（执行者=持球者）
tag @a[team=ballgame] remove cuju.tackle.victim
tag @s add cuju.tackle.victim
tag @a[team=ballgame] remove cuju.tackle.last
execute if entity @s[tag=ball.teama] as @a[team=ballgame,tag=cuju.hit.atk,tag=ball.teamb,distance=..5,sort=nearest,limit=1] run tag @s add cuju.tackle.last
execute if entity @s[tag=ball.teamb] as @a[team=ballgame,tag=cuju.hit.atk,tag=ball.teama,distance=..5,sort=nearest,limit=1] run tag @s add cuju.tackle.last
execute if entity @a[team=ballgame,tag=cuju.tackle.last] run scoreboard players add cuju.tackle board 1
execute if entity @a[team=ballgame,tag=cuju.tackle.last] if score cuju.tackle board matches 3.. run return run function minecraft:ballgame/cuju/tackle/win
execute if entity @a[team=ballgame,tag=cuju.tackle.last] as @a[team=ballgame,tag=cuju.tackle.last,limit=1] run title @s actionbar ["\u00a7e抢断中 ",{"score":{"name":"cuju.tackle","objective":"board"},"color":"red"},"\u00a7e/3"]
execute if entity @a[team=ballgame,tag=cuju.tackle.last] at @s run playsound entity.player.attack.strong player @s ~ ~ ~ 1 1 1
tag @a[team=ballgame] remove cuju.tackle.victim
tag @a[team=ballgame] remove cuju.tackle.last
