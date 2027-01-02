##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
## 返回值：1 = 已重新加入进行中的游戏；0 = 未成功（调用方继续大厅进图流程）
scoreboard players add @s globle.game 0
execute unless score @s leave matches 1.. if score @s globle.game matches ..1 run tellraw @s ["§c很抱歉，您无法重新加入游戏！"]
execute unless score @s leave matches 1.. if score @s globle.game matches 2.. run tellraw @s ["§6正在为您检查游戏状态！如果游戏仍在运行且支持重新加入，您将会重新进入游戏！\n§7您的游戏状态码：",{"score":{"objective":"globle.game","name":"@s"},"color":"gray","bold":true}]
execute if score bw.state state matches 1..5 if score @s globle.game = bw globle.game if function bedwars/during/player/rejoin run return 1
execute if score zombie.state state matches 1.. if score @s globle.game = zombie globle.game if function zombieever/rejoin run return 1
execute if score gametotal state matches 1.. if score @s globle.game = game.total globle.game if function small_games/total/rejoin run return 1

execute if score merchant.state state matches 1..99 if entity @s[tag=merchant.player] if score @s globle.game = game.merchant globle.game if function merchant/rejoin run return 1

execute if score twolf.state state matches 1.. as @s[team=wolfpeople] if function twolf/rejoin run return 1
execute if score twolf.state state matches 1.. as @s[team=wait.wolfpeople] if function twolf/rejoin run return 1


execute if score @s globle.game matches ..1 run scoreboard players reset @s globle.game
return 0
