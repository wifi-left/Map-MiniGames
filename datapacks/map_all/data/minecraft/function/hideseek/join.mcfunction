##
## 躲猫猫：加入等待区
##
execute store result score tmp.team.canjoin board run function minecraft:team/api/can_join {game:"hideseek",join:"function hideseek/join",pull:1b}
execute if score tmp.team.canjoin board matches 0 run return 0
tp @s 406 1 -431 -90 0
team join hide.wait
title @s title {"text":"方块躲猫猫","color":"aqua","bold":true}
title @s subtitle {"text":"猜猜我是谁？","color":"green"}
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1 1
clear @s
effect clear @s
# function hideseek/guide/give
tellraw @s [{"text":"[躲猫猫] ","color":"gold"},{"text":"右键《躲猫猫指南》查看规则。","color":"gray"}]
xp set @s 0 levels
xp set @s 0 points
effect give @s minecraft:instant_health 2 25 true
gamemode adventure @s
function hideseek/reset_player
execute if score hide.state state matches 1.. run function minecraft:hideseek/spec

tellraw @a [{"selector":"@s"},{"text":" 加入了",color:"green"},{"text":"方块躲猫猫",color:"aqua"},{"text":"游戏。",color:"green"}]
execute as @s[tag=GLOBAL.SPEC] run function player:spec_mode/tip
scoreboard players reset @s die
execute as @s[tag=GLOBAL.SPEC] at @s run gamemode spectator
