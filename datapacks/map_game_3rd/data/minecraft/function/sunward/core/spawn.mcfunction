##
## 阳光守卫战：生成基地核心实体与展示（位置：target 方块 (-648,-47,34) 上方平台，脚高 y=-46）
## 核心逻辑载体 marker 带标签 sunward.core（不在游戏队伍），item_display 通过原版 beacon 通道 + custom_model_data 显示核心模型（sunward/base_core），
## text_display 文本由 core/refresh_text 在生成/扣血/治疗时刷新（分数文本不会自动更新）。
##
execute in minecraft:overworld run kill @e[tag=sunward.core]
execute in minecraft:overworld run kill @e[tag=sunward.core.disp]
execute in minecraft:overworld run kill @e[tag=sunward.core.txt]
execute in minecraft:overworld run summon minecraft:marker -647.5 -46 34.5 {Tags:["sunward.core"]}
execute in minecraft:overworld run summon minecraft:item_display -647.5 -45.35 34.5 {Tags:["sunward.core.disp"],item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"minecraft:beacon","minecraft:custom_model_data":{floats:[1f]}}},item_display:"fixed",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.35f,1.35f,1.35f],right_rotation:[0f,0f,0f,1f]},brightness:{sky:15,block:15}}
execute in minecraft:overworld run summon minecraft:text_display -647.5 -43.9 34.5 {Tags:["sunward.core.txt"],billboard:"vertical",view_range:0.45f,text:{text:"核心 ",color:"aqua",bold:true,extra:[{score:{name:"sunward.core.hp",objective:"state"},color:"red"},{text:" / ",color:"gray"},{score:{name:"sunward.core.max",objective:"state"},color:"gray"}]}}
function minecraft:sunward/core/refresh_text
