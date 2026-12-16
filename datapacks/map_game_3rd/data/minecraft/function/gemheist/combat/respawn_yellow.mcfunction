tag @s remove gemheist.dead
scoreboard players reset @s gemheist.t
scoreboard players reset @s gemheist.code
gamemode adventure @s
clear @s
effect clear @s
function minecraft:gemheist/team/tp_yellow
function minecraft:gemheist/combat/heal_full
attribute @s minecraft:attack_damage base set 0
function minecraft:gemheist/items/give_weapon
item replace entity @s weapon.offhand with air
scoreboard players set @s gemheist.t 20
tag @s add gemheist.protect
title @s title {text:"已重生",color:"green"}
title @s subtitle {text:"获得 1 秒保护",color:"gray"}
execute at @s run playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1.5 1
