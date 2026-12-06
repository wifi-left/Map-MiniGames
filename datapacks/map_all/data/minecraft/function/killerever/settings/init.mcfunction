##
## 密室杀手：设置默认值（由 setup 调用）
##
scoreboard players add killer.state state 0
scoreboard players add killer.time tick 0
scoreboard players add killer.map state 0
execute unless score killer.settings.killers state matches 0..4 run scoreboard players set killer.settings.killers state 0
execute unless score killer.settings.time state matches 3..10 run scoreboard players set killer.settings.time state 5
