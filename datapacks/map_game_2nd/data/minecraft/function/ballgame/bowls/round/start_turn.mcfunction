# 正式轮次：按当前顺序找玩家并开始击球
tag @a remove bowl.current
execute as @a[tag=bowl.inplay] if score @s bowl.order = bowl.turn board run tag @s add bowl.current
execute unless entity @a[tag=bowl.current] run return run function minecraft:ballgame/bowls/round/skip
execute as @a[tag=bowl.player,gamemode=!spectator] run function minecraft:ballgame/bowls/player/to_spectator
execute as @a[tag=bowl.current] run function minecraft:ballgame/bowls/player/to_tee
scoreboard players set bowl.phase board 4
scoreboard players set bowl.timer board 600
execute as @a[tag=bowl.current] run function minecraft:ballgame/bowls/ball/spawn
execute as @a[tag=bowl.current] run title @s title ["\u00a76轮到你了"]
execute as @a[tag=bowl.current] run title @s subtitle ["\u00a7a第 ",{"score":{"name":"bowl.round","objective":"board"},"color":"gold"},"\u00a7a 轮 · 第 ",{"score":{"name":"bowl.pass","objective":"board"},"color":"gold"},"\u00a7a 球"]
execute as @a[tag=bowl.current] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
