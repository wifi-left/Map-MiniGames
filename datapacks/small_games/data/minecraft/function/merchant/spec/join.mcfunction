## 商贾传奇：游戏进行中中途加入
# 立即成为存活玩家，order 排到队尾，金币从0开始，默认从起点出发
tag @s add play.total
team join play.total @s
tag @s add merchant.player
scoreboard players operation @s globle.game = game.merchant globle.game
tag @s remove merchant.win
tag @s remove merchant.no_mini
tag @s remove merchant.turn.now
scoreboard players set @s merchant.coin 0
scoreboard players reset @s park.x
scoreboard players reset @s park.y
scoreboard players reset @s park.z
scoreboard players set @s order -1
scoreboard players add merchant.order order 1
scoreboard players operation @s order = merchant.order order
tag @s add merchant.alive
# 正处于嵌套小游戏时，不参与本次小游戏结算
execute if score merchant.minigame state matches 1 run tag @s add merchant.no_mini
gamemode spectator @s
execute in lobby run tp @s 60 50 -65 0 90
function minecraft:merchant/tips
title @s title ["§a已加入游戏"]
title @s subtitle ["§7你的回合将在本轮结束时到来"]
tellraw @s ["§7你已加入正在进行中的游戏，金币从 §e0§7 开始，将从起点出发。"]
tellraw @a[tag=play.total] [{selector:"@s"},"§7 加入了游戏。"]
