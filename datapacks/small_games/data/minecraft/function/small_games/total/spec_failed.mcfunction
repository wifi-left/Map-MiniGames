## 小游戏派对：商贾嵌套小游戏期间加入者按合集观战处理
gamemode spectator @s
team join play.total @s
tag @s add play.total
scoreboard players operation @s globle.game = game.total globle.game
tellraw @s ["§c商贾传奇嵌套小游戏进行中，你将以旁观者身份观看，下一局可加入。"]
execute as @s run function minecraft:small_games/total/spec
