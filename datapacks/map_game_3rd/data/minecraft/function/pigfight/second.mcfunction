execute if score pigfight.state state matches 2..99 run function minecraft:pigfight/testfor_over
# effect give @a[gamemode=adventure,team=pigfight] resistance 5 25 true
spawnpoint @a[gamemode=adventure,team=pigfight] 35 13 -202

execute if score pigfight.state state matches 2 run effect give @a[team=pigfight,gamemode=adventure] resistance 2 25 true
execute if score pigfight.state state matches 2 run function minecraft:pigfight/countdown

execute if score pigfight.state state matches 2..3 as @a[gamemode=adventure,team=pigfight] run function minecraft:pigfight/give_weapon