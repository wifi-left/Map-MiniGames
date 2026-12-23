gamemode spectator @a[tag=merchant.alive,tag=!GLOBAL.SPEC,gamemode=adventure]
title @s title ["§e回合结束"]
title @s subtitle ["请等待下一个玩家操作"]
title @s actionbar ["§e你的回合结束！"]
tag @s remove merchant.turn.now
function minecraft:merchant/animation/dice_clean

tellraw @s ["\n§e你的回合结束！\n"]
execute at @s run playsound minecraft:entity.player.levelup player @a[tag=play.total] ~ ~ ~ 1 2 1
execute at @s run particle minecraft:cloud ~ ~1 ~ 0.4 0.5 0.4 0.02 15 normal
scoreboard players set merchant.state state 2
function minecraft:merchant/during/next_player
