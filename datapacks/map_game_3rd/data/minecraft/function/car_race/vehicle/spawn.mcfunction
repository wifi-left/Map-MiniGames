##
## 赛车：生成盔甲架赛车（执行者=玩家 @s，位置=玩家当前位置）并骑乘
## 盔甲架承载玩家；乘客 item_display 显示 minecart + custom_model_data 自定义模型（无材质包回退原版矿车图标）
##
execute store result score car.tmp.spawnyaw temp run data get entity @s Rotation[0] 1
summon minecraft:armor_stand ~ ~ ~ {Tags:["car.vehicle","car.new"],Small:1b,Invisible:1b,Invulnerable:1b,Silent:1b,NoBasePlate:1b,PersistenceRequired:1b,DeathLootTable:"minecraft:empty",DisabledSlots:4144896,Passengers:[{id:"minecraft:item_display",Tags:["car.visual"],item:{id:"minecraft:minecart",count:1,components:{"minecraft:custom_model_data":{floats:[101f]}}},item_display:"fixed",billboard:"fixed",Glowing:1b,brightness:{sky:15,block:15},transformation:{translation:[0f,-0.47f,0f],left_rotation:[0f,1f,0f,0f],scale:[1.25f,1.25f,1.25f],right_rotation:[0f,0f,0f,1f]}}]}
execute as @e[tag=car.new,distance=..1,sort=nearest,limit=1] store result entity @s Rotation[0] float 1 run scoreboard players get car.tmp.spawnyaw temp
ride @s mount @e[tag=car.new,distance=..1,sort=nearest,limit=1]
execute on vehicle on passengers if entity @s[type=item_display,tag=car.visual] store result entity @s Rotation[0] float 1 run scoreboard players get car.tmp.spawnyaw temp
tag @e[tag=car.new] remove car.new
