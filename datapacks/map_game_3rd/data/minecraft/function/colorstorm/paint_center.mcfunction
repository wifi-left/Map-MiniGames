## 执行者 = 影子标记，执行位置 = 落点下方对齐的方块坐标（y=7）
## 若中心格不是可染色羊毛（撞墙/命中玩家/飞出场外等）则直接清掉影子，不染色
scoreboard players set colorstorm.paint.ok board 0
execute if block ~ ~ ~ minecraft:white_wool run scoreboard players set colorstorm.paint.ok board 1
execute if block ~ ~ ~ minecraft:red_wool run scoreboard players set colorstorm.paint.ok board 1
execute if block ~ ~ ~ minecraft:blue_wool run scoreboard players set colorstorm.paint.ok board 1
execute if block ~ ~ ~ minecraft:yellow_wool run scoreboard players set colorstorm.paint.ok board 1
execute if block ~ ~ ~ minecraft:lime_wool run scoreboard players set colorstorm.paint.ok board 1
execute if score colorstorm.paint.ok board matches 0 run kill @s
execute if score colorstorm.paint.ok board matches 0 run return 0

execute if entity @s[tag=colorstorm.shadow.red] run function minecraft:colorstorm/paint_red
execute if entity @s[tag=colorstorm.shadow.blue] run function minecraft:colorstorm/paint_blue
execute if entity @s[tag=colorstorm.shadow.yellow] run function minecraft:colorstorm/paint_yellow
execute if entity @s[tag=colorstorm.shadow.green] run function minecraft:colorstorm/paint_green
kill @s
