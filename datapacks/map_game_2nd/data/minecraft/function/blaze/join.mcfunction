##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader

## 燎原烽火 / Blaze Fields
# 思路： “燎原烽火”描绘战火蔓延的激烈场景。英文“Blaze”指烈火，“Fields”指原野/场地，组合起来形象且有冲击力。
# title @s title ["\u00a7c暂未完成"]
# title @s subtitle ["尽情期待！"]
# tellraw @s ["\n\u00a7e游戏仍在制作中，尽情期待！\n"]
# return fail
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"blaze",join:"function blaze/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0
team join blaze.wait @s
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"},"§a 加入了§c燎原烽火§a。"]
title @s title ["\u00a7d燎原烽火"]
title @s subtitle ["Blaze Fields"]
tellraw @s ["\n§d§lBlaze Fields §6| §a团队战争游戏。\n"]
scoreboard players reset @s blaze.job
scoreboard players reset @s blaze.pb
scoreboard players reset @s blaze.pt
scoreboard players set @s blaze.dm.job 0
scoreboard players set @s blaze.dm.auto 0
scoreboard players set @s blaze.dm.cd.ring 0
scoreboard players set @s blaze.dm.cd.spear 0
scoreboard players reset @s blaze.dm.uid
tag @s remove dm.victim
tag @s remove dm.victim.cur
tag @s remove dm.owner.cur
attribute @s minecraft:max_health base reset
attribute @s minecraft:armor base reset
attribute @s minecraft:movement_speed base reset
tag @s remove blaze.place.ok
execute in killerworld run tp @s 61 80 369 0 0

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
execute if score blaze.state state matches 1.. in killerworld run function minecraft:blaze/spec
effect give @s instant_health 2 25 true

execute as @s[tag=GLOBAL.SPEC] run function player:spec_mode/tip
# tellraw @s ["\n\u00a7c仍在制作，敬请期待。\n"]
effect give @s regeneration 2 25 true
