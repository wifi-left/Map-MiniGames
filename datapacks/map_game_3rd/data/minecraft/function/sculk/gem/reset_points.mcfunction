##
## 幽匿潜行：重置 13 个候选宝石点并随机选择 6 个活跃点
##
summon minecraft:marker -345 -43 197 {Tags:["sculk.gem.point"]}
summon minecraft:marker -366 -41 257 {Tags:["sculk.gem.point"]}
summon minecraft:marker -357 -45 262 {Tags:["sculk.gem.point"]}
summon minecraft:marker -342 -46 314 {Tags:["sculk.gem.point"]}
summon minecraft:marker -379 -46 320 {Tags:["sculk.gem.point"]}
summon minecraft:marker -396 -32 274 {Tags:["sculk.gem.point"]}
summon minecraft:marker -406 -32 273 {Tags:["sculk.gem.point"]}
summon minecraft:marker -379 -46 251 {Tags:["sculk.gem.point"]}
summon minecraft:marker -379 -46 284 {Tags:["sculk.gem.point"]}
summon minecraft:marker -343 -42 289 {Tags:["sculk.gem.point"]}
summon minecraft:marker -358 -31 257 {Tags:["sculk.gem.point"]}
summon minecraft:marker -357 -44 247 {Tags:["sculk.gem.point"]}
summon minecraft:marker -357 -44 253 {Tags:["sculk.gem.point"]}
execute as @e[tag=sculk.gem.point,sort=random,limit=6] run tag @s add sculk.gem.active
execute as @e[tag=sculk.gem.point] run scoreboard players reset @s board
