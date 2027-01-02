## 统计仍在场的队伍数（只统计当前 colorstorm 队伍中的冒险模式玩家；某队全员离场保留其染色面积/分数）
scoreboard players set colorstorm.active.teams board 0
execute if entity @a[team=colorstorm,gamemode=adventure,scores={number=0}] run scoreboard players add colorstorm.active.teams board 1
execute if entity @a[team=colorstorm,gamemode=adventure,scores={number=1}] run scoreboard players add colorstorm.active.teams board 1
execute if entity @a[team=colorstorm,gamemode=adventure,scores={number=2}] run scoreboard players add colorstorm.active.teams board 1
execute if entity @a[team=colorstorm,gamemode=adventure,scores={number=3}] run scoreboard players add colorstorm.active.teams board 1

## 时间到，或场上不足 2 队时结算
execute if score colorstorm.state state matches 2..99 if score colorstorm.time board matches ..0 run function minecraft:colorstorm/over/over
execute if score colorstorm.state state matches 2..99 if score colorstorm.time board matches 1.. if score colorstorm.active.teams board matches ..1 run function minecraft:colorstorm/over/over
