## 商贾传奇：游戏进行中中途加入
# 立即成为存活玩家，order 排到队尾，金币从0开始，默认从起点出发
tag @s add merchant.player
team join deskgame @s
scoreboard players operation @s globle.game = game.merchant globle.game
tag @s remove merchant.win
tag @s remove merchant.no_mini
tag @s remove merchant.turn.now
scoreboard players set @s merchant.coin 0
scoreboard players reset @s park.x
scoreboard players reset @s park.y
scoreboard players reset @s park.z
scoreboard players set @s order -1
scoreboard players add desk.merchant.order order 1
scoreboard players operation @s order = desk.merchant.order order
tag @s add merchant.alive
# 正处于小游戏状态时，不参与本次小游戏结算
execute if score desk.state state matches 6 run tag @s add merchant.no_mini
gamemode spectator @s
execute in lobby run tp @s 60 50 -65 0 90
function minecraft:merchant/tips
title @s title ["\u00a7a已加入游戏"]
title @s subtitle ["\u00a77你的回合将在本轮结束时到来"]
tellraw @s ["\u00a77你已加入正在进行中的游戏，金币从 \u00a7e0\u00a77 开始，将从起点出发。"]
tellraw @a[team=deskgame] [{selector:"@s"},"\u00a77 加入了游戏。"]
