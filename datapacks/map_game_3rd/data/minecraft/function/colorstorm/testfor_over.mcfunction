## 统计仍在场的队伍数（某队全员离场保留其染色面积/分数）
scoreboard players set colorstorm.active.teams board 0
execute if entity @a[tag=colorstorm.red,gamemode=adventure] run scoreboard players add colorstorm.active.teams board 1
execute if entity @a[tag=colorstorm.blue,gamemode=adventure] run scoreboard players add colorstorm.active.teams board 1
execute if entity @a[tag=colorstorm.yellow,gamemode=adventure] run scoreboard players add colorstorm.active.teams board 1
execute if entity @a[tag=colorstorm.green,gamemode=adventure] run scoreboard players add colorstorm.active.teams board 1

## 时间到，或场上不足 2 队时结算
execute if score colorstorm.state state matches 2..99 if score colorstorm.time board matches ..0 run function minecraft:colorstorm/over/over
execute if score colorstorm.state state matches 2..99 if score colorstorm.time board matches 1.. if score colorstorm.active.teams board matches ..1 run function minecraft:colorstorm/over/over
