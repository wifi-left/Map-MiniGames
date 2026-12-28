##
## 赛车：使用道具·追踪弹（自动追踪前方最近对手，命中减速 40% 持续 2 秒并轻微击退）
##
advancement revoke @s only minecraft:car_race/use_homing
execute unless score car.state state matches 4 run return 0
execute unless entity @s[team=car.play,gamemode=adventure] run return 0
scoreboard players operation car.tmp.owner temp = @s car.uid
execute on vehicle at @s rotated as @s positioned ^ ^ ^1.2 run summon minecraft:item_display ~ ~0.4 ~ {Tags:["car.bullet","car.new"],item:{id:"minecraft:spectral_arrow",count:1,components:{"minecraft:custom_model_data":{floats:[101f]}}},item_display:"fixed",billboard:"vertical",Glowing:1b,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=item_display,tag=car.bullet,tag=car.new] run scoreboard players operation @s car.uid = car.tmp.owner temp
execute as @e[type=item_display,tag=car.bullet,tag=car.new] run scoreboard players operation @s car.pt = car.cfg.bullet.life board
tag @e[tag=car.new] remove car.new
title @s actionbar {"text":"已发射追踪弹","color":"light_purple","bold":true}
execute at @s run playsound entity.arrow.shoot player @s ~ ~ ~ 1 1.5 1
