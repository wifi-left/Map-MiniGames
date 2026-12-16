scoreboard players set colorstorm.state state 0
execute in minecraft:overworld run fill 2 7 -284 52 7 -234 minecraft:white_wool
execute in minecraft:overworld run forceload remove 2 -284 52 -234
execute in minecraft:overworld run kill @e[type=snowball,tag=colorstorm.snow]
execute in minecraft:overworld run kill @e[tag=colorstorm.shadow]

execute if entity @a[team=colorstorm,tag=play.total] run function minecraft:small_games/total/next_game_trigger
execute as @a[team=colorstorm,gamemode=survival] run gamemode spectator @s
execute as @a[team=colorstorm,gamemode=adventure] run gamemode spectator @s
execute as @a[team=colorstorm,gamemode=!creative] run function minecraft:colorstorm/join
team modify colorstorm friendlyFire false
