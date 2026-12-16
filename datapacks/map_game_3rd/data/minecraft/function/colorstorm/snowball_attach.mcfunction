## 执行者 = 刚投出的雪球：给它挂一个影子标记（乘客），雪球撞到方块/实体消失时影子停在落点
execute if entity @s[tag=colorstorm.snow.attached] run return 0
tag @s add colorstorm.snow
tag @s add colorstorm.snow.attached
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["colorstorm.shadow","colorstorm.shadow.new","colorstorm.shadow.attached"]}
execute if entity @s[tag=colorstorm.snow.red] run tag @e[tag=colorstorm.shadow.new,limit=1] add colorstorm.shadow.red
execute if entity @s[tag=colorstorm.snow.blue] run tag @e[tag=colorstorm.shadow.new,limit=1] add colorstorm.shadow.blue
execute if entity @s[tag=colorstorm.snow.yellow] run tag @e[tag=colorstorm.shadow.new,limit=1] add colorstorm.shadow.yellow
execute if entity @s[tag=colorstorm.snow.green] run tag @e[tag=colorstorm.shadow.new,limit=1] add colorstorm.shadow.green
ride @e[tag=colorstorm.shadow.new,limit=1] mount @s
tag @e[tag=colorstorm.shadow.new] remove colorstorm.shadow.new
