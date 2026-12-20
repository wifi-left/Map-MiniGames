## 商贾传奇：开局倒计时（state=1）期间加入
# 按正常开局玩家处理：初始金币1500，随机分配 order，与开局玩家一起参与
tag @s add merchant.player
team join deskgame @s
scoreboard players operation @s globle.game = game.merchant globle.game
tag @s remove merchant.win
tag @s remove merchant.no_mini
tag @s remove merchant.turn.now
scoreboard players set @s merchant.coin 1500
scoreboard players reset @s park.x
scoreboard players reset @s park.y
scoreboard players reset @s park.z
tag @s add merchant.alive
gamemode adventure @s
scoreboard players set @s order -1
function minecraft:merchant/give_order
gamemode spectator @s
execute in lobby run tp @s 60 50 -65 0 90
function minecraft:merchant/tips
tellraw @s ["\u00a77你已在开局倒计时期间加入，将作为正常开局玩家参与游戏。"]
tellraw @a[team=deskgame] [{selector:"@s"},"\u00a77 加入了游戏。"]
