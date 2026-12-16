##
## 宝石大劫案：加入等待大厅
##
# 组队统一 API：多人游戏“仅队长可进入 + 队长进入时自动把队员一起拉进来”
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"gemheist",join:"function gemheist/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

team join gemheist.wait @s
team modify gemheist.wait friendlyFire false
gamemode adventure @s[gamemode=spectator]
title @s title [{bold:true,color:"aqua",text:"宝石大劫案"}]
title @s subtitle ["抢宝石 · 守仓库 · 偷对手！"]
tellraw @a [{"selector":"@s"}," §a加入了",{bold:true,color:"aqua",text:" 宝石大劫案"}]
tellraw @s ["\n ",{bold:true,color:"aqua",text:"宝石大劫案"},"§6：抢夺中央宝石送回自家仓库，先交满 9 颗或 5 分钟内最多者获胜！空手点击敌方仓库可读条偷取宝石！\n"]
execute in minecraft:overworld run tp @s 673 -17 -336 0 0
execute in minecraft:overworld run spawnpoint @s 673 -17 -336

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
attribute @s minecraft:attack_damage base reset
item replace entity @s weapon.offhand with air
execute if entity @s[tag=gemheist.carry.stolen] if score gemheist.state state matches 3..99 run function minecraft:gemheist/gem/recover_logout
tag @s remove gemheist.play
tag @s remove gemheist.carry
tag @s remove gemheist.carry.stolen
tag @s remove gemheist.channel
tag @s remove gemheist.stealcd
tag @s remove gemheist.dead
tag @s remove gemheist.protect
tag @s remove gemheist.clicker
tag @s remove gemheist.pick.ok
tag @s remove gemheist.hit.atk
tag @s remove gemheist.hit.vic
tag @s remove gemheist.hit.choose
scoreboard players reset @s gemheist.t
scoreboard players reset @s gemheist.code
scoreboard players reset @s fireball
advancement revoke @s only gemheist/melee_hit
advancement revoke @s only gemheist/hurt_player
function player:full_health
execute if score gemheist.state state matches 1.. run function minecraft:gemheist/spec
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
