title @s actionbar ["§c你的路程结束！"]

tellraw @s ["§c你的路程结束！"]
playsound entity.player.levelup player @s ~ ~ ~ 1 2 1
scoreboard players set merchant.state state 5
function minecraft:merchant/player/action/setpoint
execute at @s run function minecraft:merchant/player/action/detect_event
