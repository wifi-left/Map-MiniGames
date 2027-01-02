##
## 宝石大劫案：对局开始单个参与者初始化（执行者=玩家）
##
gamemode adventure @s
effect clear @s
clear @s
attribute @s minecraft:attack_damage base set 0
function minecraft:gemheist/items/give_weapon
function minecraft:gemheist/combat/heal_full
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.stealcd
tag @s remove gemheist.dead
tag @s remove gemheist.protect
scoreboard players reset @s gemheist.t
scoreboard players reset @s gemheist.code
item replace entity @s weapon.offhand with air
title @s title {text:"游戏开始!",color:"green",bold:true}
title @s subtitle {text:"抢夺宝石并送回基地！",color:"yellow"}
execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1
