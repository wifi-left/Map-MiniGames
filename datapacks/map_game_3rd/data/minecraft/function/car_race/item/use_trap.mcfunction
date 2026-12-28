##
## 赛车：使用道具·减速陷阱（向后放置，最先触碰的对手减速 50% 持续 3 秒）
##
advancement revoke @s only minecraft:car_race/use_trap
execute unless score car.state state matches 4 run return 0
execute unless entity @s[team=car.play,gamemode=adventure] run return 0
scoreboard players operation car.tmp.owner temp = @s car.uid
execute on vehicle at @s rotated as @s positioned ^ ^ ^-2.2 run summon minecraft:item_display ~ ~0.4 ~ {Tags:["car.trap","car.new"],item:{id:"minecraft:cobweb",count:1,components:{"minecraft:custom_model_data":{floats:[101f]}}},item_display:"fixed",billboard:"vertical",Glowing:1b,brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f],right_rotation:[0f,0f,0f,1f]}}
execute as @e[type=item_display,tag=car.trap,tag=car.new] run scoreboard players operation @s car.uid = car.tmp.owner temp
tag @e[tag=car.new] remove car.new
title @s actionbar {"text":"已向后放置减速陷阱","color":"dark_gray","bold":true}
execute at @s run playsound block.slime_block.place player @s ~ ~ ~ 1 1 1
