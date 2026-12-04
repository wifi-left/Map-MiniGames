##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# say @a[tag=bw.play]
# 游戏中途终止：立即停止还没跑完的地图复制
function utils:reset/cancel
scoreboard players reset * bw.tmp.ir
scoreboard players reset * bw.tmp.gd
scoreboard players reset * bw.tmp.dm
scoreboard players reset * bw.tmp.em
scoreboard players reset * bw.axe
scoreboard players reset * bw.pickaxe
scoreboard players reset * bw.armor
tag @a remove bw.attack
tellraw @a ["\n§f§l 起床战争 ＞ §c发生了一些问题，正在尝试修复。\n"]
tag @a remove bw.armor
tag @a remove bw.speed
tag @a remove bw.jump
tag @a remove bw.fasti
tag @a remove bw.fastii
tag @a remove bw.shears
scoreboard players set bw.state state 6
tag @a remove bw.play
gamemode spectator @a[tag=bw.player]
clear @a[tag=bw.player]
effect clear @a[tag=bw.player]
function bedwars/after/over
function minecraft:bedwars/resets/area_forceload_remove
kill @e[type=item]

