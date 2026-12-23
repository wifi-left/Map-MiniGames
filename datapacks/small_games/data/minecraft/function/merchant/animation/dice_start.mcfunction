## 商贾传奇：生成骰子展示实体并初始化摇动动画
# 清理旧骰子
function minecraft:merchant/animation/dice_clean
# 初始化动画参数
scoreboard players set merchant.roll.time board 0
scoreboard players set merchant.roll.next board 1
scoreboard players set merchant.roll.show board 0
scoreboard players set merchant.roll.rot board 0
# 标题时长：0.1 秒淡入、2.25 秒停留、0.25 秒淡出
title @a[tag=play.total] times 2 45 5
title @a[tag=play.total] title ["§6§l摇骰子中..."]
title @a[tag=play.total] subtitle [{text:"[",color:gold,bold:true},{text:"?",color:yellow,bold:true},{text:"]",color:gold,bold:true}]
# 在行动玩家当前位置上方约 1.2 格生成 item_display，复用现有骰子模型（普通/小/大）
execute if score merchant.touzi.type board matches 1 at @s run summon minecraft:item_display ~ ~1.2 ~ {Tags:["merchant.dice"],item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:custom_model_data":{floats:[24f]}}},item_display:"fixed",billboard:"fixed",Glowing:1b,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f],right_rotation:[0f,0f,0f,1f]}}
execute if score merchant.touzi.type board matches 2 at @s run summon minecraft:item_display ~ ~1.2 ~ {Tags:["merchant.dice"],item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:custom_model_data":{floats:[25f]}}},item_display:"fixed",billboard:"fixed",Glowing:1b,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.72f,0.72f,0.72f],right_rotation:[0f,0f,0f,1f]}}
execute if score merchant.touzi.type board matches 3 at @s run summon minecraft:item_display ~ ~1.2 ~ {Tags:["merchant.dice"],item:{id:"minecraft:carrot_on_a_stick",count:1,components:{"minecraft:custom_model_data":{floats:[26f]}}},item_display:"fixed",billboard:"fixed",Glowing:1b,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.05f,1.05f,1.05f],right_rotation:[0f,0f,0f,1f]}}
# 开始音效（所有队内玩家与旁观者）
execute at @s run playsound minecraft:block.note_block.pling player @a[tag=play.total] ~ ~ ~ 1 1.8 1
