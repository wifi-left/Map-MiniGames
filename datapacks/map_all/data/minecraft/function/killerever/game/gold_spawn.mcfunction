##
## 密室杀手：刷新一个金锭
##
execute if score killer.state state matches 2 run function minecraft:killerever/spawn_item
scoreboard players set killer.gold tick 0
