##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 堆积上限：附近金锭最多堆到 16 个就不再生成（没人捡时）
execute if score temp board matches ..15 run summon item ~ ~0.5 ~ {Item:{id:"minecraft:gold_ingot",count:1,components:{"minecraft:can_break":[{blocks:"#minecraft:bedblocks"}],"minecraft:tooltip_display":{hidden_components:["minecraft:can_break","minecraft:can_place_on"]},"minecraft:can_place_on":[{blocks:"#minecraft:bwplace"}],"minecraft:custom_data":{xp:1}}},Tags:["bw.gen.item"]}


