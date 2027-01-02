##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 商贾模式进行中由 merchant/rejoin 接管，避免派对重连覆盖商贾进度
execute if score merchant.state state matches 1..99 if entity @s[tag=merchant.player] if score @s globle.game = game.merchant globle.game run return fail
scoreboard players reset @s leave
execute as @s at @s run tellraw @a[tag=play.total] [{"selector":"@s"},"§7 重新加入了游戏。"]
tellraw @s ["\n§7   本次游戏仍然有效，您已加入游戏！\n   §7您可以使用 §6/trigger hub§7返回大厅\n"]
team join play.total
tag @s add merchant.rejoin
function minecraft:small_games/total/spec
tag @s remove merchant.rejoin
# 返回值：1 = 重连成功；fail（上方）= 商贾接管，交给 merchant/rejoin
return 1