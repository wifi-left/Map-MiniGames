##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 组队统一 API：多人游戏“仅队长可进入 + 队长进入时自动把队员一起拉进来”
# （单人游戏、或不想受这个限制的游戏，请把下面两行删掉）
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"jumpice",join:"function jumpice/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0

team join jumpice @s
gamemode adventure @s[gamemode=spectator]
tellraw @a [{"selector":"@s"}," \u00a7a加入了",{bold:true,color:"aqua",text:"踩踩冰大作战"}]
title @s title [{bold:true,color:"aqua",text:"踩踩冰大作战"}]
title @s subtitle ["碎冰冰，踩踩踩！"]
tellraw @s ["\n ",{bold:true,color:"aqua",text:"踩踩冰大作战"},"\u00a76：在冰上跳跃以踩碎冰！让敌人全部掉下去！\n"]
execute in minecraft:overworld run tp @s 5 32 -147 -90 0

execute at @s run playsound entity.player.levelup player @s ~ ~ ~ 10 1 1
clear @s
effect clear @s
execute if score jumpice.state state matches 1.. run function minecraft:jumpice/spec
function player:full_health
tellraw @s[tag=GLOBAL.SPEC] ["\n§7  你已开启§b全局旁观者模式§7。\n  §7由于你进入游戏后会变为旁观模式，请使用 §6/trigger hub§7 返回大厅。\n  ",{"text":"§a§l点击此处，或者使用 §6§l/trigger spec set 3 §a§l退出全局旁观者模式","bold":true,"click_event":{"action":"run_command","command":"/trigger spec set 3"},"hover_event":{"action":"show_text","value":"§c点击此处退出全局旁观者模式"}},"\n"]
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
