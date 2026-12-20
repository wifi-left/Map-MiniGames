##
## 兽圈争霸：每 tick 逻辑（由 map_main/main 在 ranch.state 1.. 时调用）
##
execute if score ranch.state state matches 3 run function minecraft:ranch/tick_phase1
execute if score ranch.state state matches 4 run function minecraft:ranch/tick_phase2
