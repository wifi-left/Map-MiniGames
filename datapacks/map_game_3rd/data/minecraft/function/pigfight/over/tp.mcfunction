scoreboard players set pigfight.state state 0
execute if entity @a[team=pigfight,tag=play.total] run function minecraft:small_games/total/next_game_trigger
execute as @a[team=pigfight,gamemode=survival] run gamemode spectator @s
execute as @a[team=pigfight,gamemode=adventure] run gamemode spectator @s
execute as @a[team=pigfight,gamemode=!creative] run function minecraft:pigfight/join
team modify pigfight friendlyFire false
