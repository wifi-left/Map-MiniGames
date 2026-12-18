##
## 方块问答王：在题目展示区基准 (-452.5, -59.5, 433.5) 整体 x+1 = (-451.5, -59.5, 433.5) 创建展示实体
## 状态栏/题干/选项/解析全部合并为同一个多行 text_display；
## 图标 item_display 位于同一基准坐标，图标存在时文本整体上移 1 格
##
execute in minecraft:overworld run kill @e[tag=quizzer.display]

# 唯一文本展示实体（状态栏/题干/选项/解析共用）
execute in minecraft:overworld run summon minecraft:text_display -451.5 -59.5 433.5 {Tags:["quizzer.display","quizzer.disp.text","quizzer.disp.main"],billboard:"vertical",alignment:"center",see_through:0b,default_background:0b,background:1073741824,line_width:360,shadow:1b,text_opacity:-1b,transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.65f,0.65f,0.65f],right_rotation:[0f,0f,0f,1f]},text:""}

# 图标展示实体（无图标时隐藏）
execute in minecraft:overworld run summon minecraft:item_display -451.5 -59.5 433.5 {Tags:["quizzer.display","quizzer.disp.icon"],billboard:"vertical",item_display:"gui",item:{id:"minecraft:stone",count:1},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}
