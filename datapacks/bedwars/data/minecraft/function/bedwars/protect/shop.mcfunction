# 起床战争：商店保护（相对商店文字标记；标记位于柜台上方 1.5 格）
# dy=-1 是柜台所在层，只检查四周，不检查柜台本身；dy=0/1 是柜台上方
# 命中 #minecraft:bedblocks 视为玩家放置，掉落成物品后清空

execute positioned ~-1 ~-1 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~-1 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~-1 ~-1 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~-1 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~0 ~-1 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~-1 ~-1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~-1 ~0 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
execute positioned ~1 ~-1 ~1 if block ~ ~ ~ #minecraft:bedblocks run function minecraft:bedwars/protect/remove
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
