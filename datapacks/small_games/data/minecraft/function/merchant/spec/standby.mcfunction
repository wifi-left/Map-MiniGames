## 商贾传奇：仅旁观，不参与游戏（全局旁观者 / 已结束的对局）
tag @s add merchant.player
team join deskgame @s
scoreboard players operation @s globle.game = game.merchant globle.game
tag @s remove merchant.alive
tag @s remove merchant.turn.now
tag @s remove merchant.win
tag @s remove merchant.no_mini
scoreboard players reset @s order
scoreboard players set @s merchant.coin 0
gamemode spectator @s
execute in lobby run tp @s 60 50 -65 0 90
tellraw @s ["\u00a77你正在旁观商贾传奇，不参与本局游戏。"]
