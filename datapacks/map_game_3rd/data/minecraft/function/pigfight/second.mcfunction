execute if score pigfight.state state matches 2..99 run function minecraft:pigfight/testfor_over
# effect give @a[gamemode=adventure,team=pigfight] resistance 5 25 true
spawnpoint @a[gamemode=adventure,team=pigfight] 35 13 -202

execute if score pigfight.state state matches 2 run effect give @a[team=pigfight,gamemode=adventure] resistance 2 25 true
execute if score pigfight.state state matches 2 run function minecraft:pigfight/countdown

# 对局中：360 秒倒计时，超时平局
execute if score pigfight.state state matches 3..99 run scoreboard players remove pigfight.time board 1
execute if score pigfight.state state matches 3..99 if score pigfight.time board matches 1.. run title @a[team=pigfight] actionbar ["§e剩余时间：",{score:{name:"pigfight.time",objective:"board"},color:"red"},"§es"]
execute if score pigfight.state state matches 3..99 if score pigfight.time board matches ..0 run function minecraft:pigfight/over/draw

execute if score pigfight.state state matches 2..3 as @a[gamemode=adventure,team=pigfight] run function minecraft:pigfight/give_weapon