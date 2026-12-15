tellraw @a[team=pigfight] [{selector:"@s"},{text:" 淘汰了。",color:red}]
tellraw @s ["\n\u00a7c你被淘汰了。\n"]
playsound entity.enderman.teleport player @s ~ ~ ~ 1 0 1
gamemode spectator @s
function player:full_health
scoreboard players set game.leftplayer temp 0
execute as @a[team=pigfight,gamemode=adventure] run scoreboard players add game.leftplayer temp 1
clear @s
execute if score game.leftplayer temp matches 0 run function minecraft:small_games/total/win_score {score:5}
execute if score game.leftplayer temp matches 1 run function minecraft:small_games/total/win_score {score:4}
execute if score game.leftplayer temp matches 2 run function minecraft:small_games/total/win_score {score:3}
execute if score game.leftplayer temp matches 3 run function minecraft:small_games/total/win_score {score:2}
execute if score game.leftplayer temp matches 4 run function minecraft:small_games/total/win_score {score:1}
tp @s 5 30 -201 0 90