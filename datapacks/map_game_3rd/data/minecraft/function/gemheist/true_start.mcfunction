##
## 宝石大劫案：开始对局（准备倒计时结束）
##
scoreboard players set gemheist.state state 3
scoreboard players set gemheist.time board 300
scoreboard players set gemheist.spawn.t board 15

## 重新确认队伍位置与状态
execute as @a[tag=gemheist.play,team=gemheist.red] run function gemheist/team/tp_red
execute as @a[tag=gemheist.play,team=gemheist.blue] run function gemheist/team/tp_blue
execute as @a[tag=gemheist.play,team=gemheist.yellow] run function gemheist/team/tp_yellow
execute as @a[tag=gemheist.play,team=gemheist.green] run function gemheist/team/tp_green

gamemode adventure @a[tag=gemheist.play]
execute as @a[tag=gemheist.play] run effect clear @s
execute as @a[tag=gemheist.play] run clear @s
execute as @a[tag=gemheist.play] run attribute @s minecraft:attack_damage base set 0
execute as @a[tag=gemheist.play] run function gemheist/items/give_weapon
execute as @a[tag=gemheist.play] run function gemheist/combat/heal_full
tag @a[tag=gemheist.play] remove gemheist.carry
tag @a[tag=gemheist.play] remove gemheist.carry.stolen
tag @a[tag=gemheist.play] remove gemheist.channel
tag @a[tag=gemheist.play] remove gemheist.stealcd
tag @a[tag=gemheist.play] remove gemheist.dead
tag @a[tag=gemheist.play] remove gemheist.protect
scoreboard players reset @a[tag=gemheist.play] gemheist.t
scoreboard players reset @a[tag=gemheist.play] gemheist.code
item replace entity @a[tag=gemheist.play] weapon.offhand with air

title @a[tag=gemheist.play] title {text:"游戏开始!",color:"green",bold:true}
title @a[tag=gemheist.play] subtitle {text:"抢夺宝石并送回基地！",color:"yellow"}
execute as @a[tag=gemheist.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 2 1

function minecraft:gemheist/gem/spawn_center
function minecraft:gemheist/rules/update_counts
function minecraft:gemheist/display
