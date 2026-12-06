# 起床战争：出生点保护（相对出生点标记，水平 ±1，脚部及以上 3 层）
# 命中 #minecraft:bedblocks 视为玩家放置，掉落成物品后清空

execute positioned ~-1 ~0 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~0 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~0 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~0 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~0 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~0 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~0 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~0 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~0 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~1 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~1 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~1 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~1 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~1 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~1 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~1 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~1 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~1 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~2 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~2 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~2 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~2 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~2 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~2 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~2 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~2 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~2 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
