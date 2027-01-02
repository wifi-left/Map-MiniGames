##
## 阳光守卫战：在塔位放置指定装置（执行者 = 塔位锚点 @s，位置在塔位中心）
## 输入：@s 的 data.sunward.site；#sunward.place.type temp（1..18）
##
scoreboard players set #sunward.place.cost temp 0
execute if score #sunward.place.type temp matches 1 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.1 board
execute if score #sunward.place.type temp matches 2 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.2 board
execute if score #sunward.place.type temp matches 3 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.3 board
execute if score #sunward.place.type temp matches 4 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.4 board
execute if score #sunward.place.type temp matches 5 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.5 board
execute if score #sunward.place.type temp matches 6 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.6 board
execute if score #sunward.place.type temp matches 7 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.7 board
execute if score #sunward.place.type temp matches 8 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.8 board
execute if score #sunward.place.type temp matches 9 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.9 board
execute if score #sunward.place.type temp matches 10 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.10 board
execute if score #sunward.place.type temp matches 11 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.11 board
execute if score #sunward.place.type temp matches 12 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.12 board
execute if score #sunward.place.type temp matches 13 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.13 board
execute if score #sunward.place.type temp matches 14 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.14 board
execute if score #sunward.place.type temp matches 15 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.15 board
execute if score #sunward.place.type temp matches 16 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.16 board
execute if score #sunward.place.type temp matches 17 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.17 board
execute if score #sunward.place.type temp matches 18 run scoreboard players operation #sunward.place.cost temp = sunward.dcfg.cost.18 board
execute if score sunward.sun state < #sunward.place.cost temp run return run function minecraft:sunward/tower/no_sun

# 扣除阳光
scoreboard players operation sunward.sun state -= #sunward.place.cost temp

# 装置逻辑载体（marker）
execute in minecraft:overworld run summon minecraft:marker ~ ~ ~ {Tags:["sunward.device","sunward.new"],data:{sunward:{}}}
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.site int 1 run data get entity @s data.sunward.site
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.dtype int 1 run scoreboard players get #sunward.place.type temp
data modify entity @e[tag=sunward.new,limit=1] data.sunward.lvl set value 1
data modify entity @e[tag=sunward.new,limit=1] data.sunward.cd set value 0
execute if score #sunward.place.type temp matches 1 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.1 board
execute if score #sunward.place.type temp matches 2 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.2 board
execute if score #sunward.place.type temp matches 3 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.3 board
execute if score #sunward.place.type temp matches 4 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.4 board
execute if score #sunward.place.type temp matches 5 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.5 board
execute if score #sunward.place.type temp matches 6 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.6 board
execute if score #sunward.place.type temp matches 7 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.7 board
execute if score #sunward.place.type temp matches 8 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.8 board
execute if score #sunward.place.type temp matches 9 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.9 board
execute if score #sunward.place.type temp matches 10 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.10 board
execute if score #sunward.place.type temp matches 11 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.11 board
execute if score #sunward.place.type temp matches 12 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.12 board
execute if score #sunward.place.type temp matches 13 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.13 board
execute if score #sunward.place.type temp matches 14 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.14 board
execute if score #sunward.place.type temp matches 15 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.15 board
execute if score #sunward.place.type temp matches 16 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.16 board
execute if score #sunward.place.type temp matches 17 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.17 board
execute if score #sunward.place.type temp matches 18 store result entity @e[tag=sunward.new,limit=1] data.sunward.hp int 1 run scoreboard players get sunward.dcfg.hp.18 board
execute store result entity @e[tag=sunward.new,limit=1] data.sunward.maxhp int 1 run data get entity @e[tag=sunward.new,limit=1] data.sunward.hp

# 展示文字（text_display）与展示模型（item_display）
execute in minecraft:overworld run summon minecraft:text_display ~ ~2.9 ~ {Tags:["sunward.device.txt","sunward.new.txt"],data:{sunward:{}},billboard:"vertical",view_range:0.45f,text:{text:""}}
execute if score #sunward.place.type temp matches 1 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:daylight_detector","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 2 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:target","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 3 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:packed_ice","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 4 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:stone_bricks","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 5 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:end_crystal","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 6 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:grindstone","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 7 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:arrow","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 8 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:magma_block","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 9 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:smithing_table","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 10 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:tripwire_hook","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 11 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:spider_eye","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 12 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:end_rod","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 13 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:snow_block","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 14 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:glowstone","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 15 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:gold_ingot","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 16 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:golden_carrot","minecraft:custom_model_data":{floats:[2f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 17 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:netherite_block","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}
execute if score #sunward.place.type temp matches 18 run summon minecraft:item_display ~ ~1.65 ~ {Tags:["sunward.device.disp","sunward.new.disp"],data:{sunward:{}},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:respawn_anchor","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]}}

execute store result entity @e[tag=sunward.new.txt,limit=1] data.sunward.site int 1 run data get entity @s data.sunward.site
execute store result entity @e[tag=sunward.new.disp,limit=1] data.sunward.site int 1 run data get entity @s data.sunward.site
execute as @e[tag=sunward.new,limit=1] at @s run function minecraft:sunward/tower/refresh_text
tag @e[tag=sunward.new] remove sunward.new
tag @e[tag=sunward.new.disp] remove sunward.new.disp
tag @e[tag=sunward.new.txt] remove sunward.new.txt
execute as @a[team=sunward,tag=sunward.clicker] at @s run playsound block.note_block.pling player @s ~ ~ ~ 1 1.4 1
