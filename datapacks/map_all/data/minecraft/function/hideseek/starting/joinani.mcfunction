##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
team join hide.play.ani
clear @s
# give @s 
# item replace entity @s inventory.26 with arrow
# give @s 
scoreboard players set @s LRS_START_DJS 1
# 按当前地图分发开局位置（详见 hideseek/maps/<n>/ani_spawn）
function hideseek/maps/ani_spawn

function hideseek/defaultanimal

tellraw @s ["\n§b   你的身份是：躲藏者。\n§6温馨提示：§b潜行时可以让方块对其。"]

