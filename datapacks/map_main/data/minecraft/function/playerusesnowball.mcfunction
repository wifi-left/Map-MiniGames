##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 默认不再有全局「雪球 -> 火球」转换，雪球会正常作为弹体存在。
# 这里只保留起床战争蠹虫雪球处理：给刚投出的雪球打队伍标签并挂影子。
execute as @s[tag=bw.player] at @s run function bedwars/item/playersnowball
scoreboard players reset @s use.snowball
