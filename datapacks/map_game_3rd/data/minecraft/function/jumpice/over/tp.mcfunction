scoreboard players set jumpice.state state 0
execute if entity @a[team=jumpice,tag=play.total] run function minecraft:small_games/total/next_game_trigger
execute as @a[team=jumpice,gamemode=survival] run gamemode spectator @s
execute as @a[team=jumpice,gamemode=adventure] run gamemode spectator @s
execute as @a[team=jumpice,gamemode=!creative] run function minecraft:jumpice/join
team modify jumpice friendlyFire false
