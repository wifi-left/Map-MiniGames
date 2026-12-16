## 宏：染色一格（dx/dz 为相对中心偏移，color 为队伍，wool 为对应羊毛方块）
## 执行位置 = 对齐后的中心方块坐标
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:white_wool run scoreboard players add colorstorm.area.$(color) state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:white_wool run setblock ~ ~ ~ minecraft:$(wool)
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:red_wool run scoreboard players remove colorstorm.area.red state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:red_wool run scoreboard players add colorstorm.area.$(color) state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:red_wool run setblock ~ ~ ~ minecraft:$(wool)
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:blue_wool run scoreboard players remove colorstorm.area.blue state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:blue_wool run scoreboard players add colorstorm.area.$(color) state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:blue_wool run setblock ~ ~ ~ minecraft:$(wool)
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:yellow_wool run scoreboard players remove colorstorm.area.yellow state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:yellow_wool run scoreboard players add colorstorm.area.$(color) state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:yellow_wool run setblock ~ ~ ~ minecraft:$(wool)
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:lime_wool run scoreboard players remove colorstorm.area.green state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:lime_wool run scoreboard players add colorstorm.area.$(color) state 1
$execute positioned ~$(dx) ~ ~$(dz) if block ~ ~ ~ minecraft:lime_wool run setblock ~ ~ ~ minecraft:$(wool)
