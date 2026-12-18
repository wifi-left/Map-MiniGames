##
## 方块扫雷：执行揭开格子（执行者为格子 marker，位置=格子中心；调用方保证安全且未揭开）
## 隐藏格 pale_oak_log；已揭开格换对应颜色混凝土（0 格白色，数字格按数字颜色），数字格放大显示数字
##
tag @s add sweeper.rev
scoreboard players add sweeper.cur.round board 1
scoreboard players add sweeper.cur.total board 1
scoreboard players add sweeper.revealed board 1
execute if score @s sweeper.adj matches 0 run tag @s add sweeper.zero
execute if score @s sweeper.adj matches 0 run setblock ~ ~ ~ white_concrete
execute if score @s sweeper.adj matches 1 run setblock ~ ~ ~ light_blue_concrete
execute if score @s sweeper.adj matches 1 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"1",color:"aqua"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
execute if score @s sweeper.adj matches 2 run setblock ~ ~ ~ green_concrete
execute if score @s sweeper.adj matches 2 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"2",color:"green"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
execute if score @s sweeper.adj matches 3 run setblock ~ ~ ~ red_concrete
execute if score @s sweeper.adj matches 3 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"3",color:"red"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
execute if score @s sweeper.adj matches 4 run setblock ~ ~ ~ blue_concrete
execute if score @s sweeper.adj matches 4 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"4",color:"blue"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
execute if score @s sweeper.adj matches 5 run setblock ~ ~ ~ yellow_concrete
execute if score @s sweeper.adj matches 5 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"5",color:"gold"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
execute if score @s sweeper.adj matches 6 run setblock ~ ~ ~ cyan_concrete
execute if score @s sweeper.adj matches 6 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"6",color:"dark_aqua"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
execute if score @s sweeper.adj matches 7 run setblock ~ ~ ~ white_concrete
execute if score @s sweeper.adj matches 7 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"7",color:"white"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
execute if score @s sweeper.adj matches 8 run setblock ~ ~ ~ gray_concrete
execute if score @s sweeper.adj matches 8 run summon minecraft:text_display ~ ~1.1 ~0.3 {Tags:["sweeper.num"],alignment:"center",background:1073741824,default_background:0b,line_width:200,see_through:0b,shadow:1b,text:{text:"8",color:"gray"},text_opacity:-1b,transformation:{left_rotation:[-0.7071068f,0.0f,0.0f,0.7071068f],right_rotation:[0.0f,0.0f,0.0f,1.0f],scale:[2.0f,2.0f,2.0f],translation:[0.0f,0.0f,0.0f]}}
