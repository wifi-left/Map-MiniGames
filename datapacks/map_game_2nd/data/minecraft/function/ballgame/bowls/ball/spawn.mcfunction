# 在当前玩家回合发球点生成该玩家的硫方怪球与名牌
execute in overworld run tag @e[type=sulfur_cube,tag=bowl.ball.new] remove bowl.ball.new
execute if score bowl.phase board matches 2 run execute in overworld run summon minecraft:sulfur_cube 683 -58 -220 {Tags:["ballgame.bowl","bowl.ball","bowl.ball.await","bowl.ball.new"],CustomName:{text:"\u00a7e准度球",bold:true},CustomNameVisible:true,AgeLocked:true,Size:0,from_bucket:true,PersistenceRequired:true,Silent:true,DeathLootTable:"minecraft:empty",equipment:{body:{count:1,id:"minecraft:hay_block"}}}
execute if score bowl.phase board matches 4 if score bowl.pass board matches 1 run execute in overworld run summon minecraft:sulfur_cube 683 -58 -220 {Tags:["ballgame.bowl","bowl.ball","bowl.ball.await","bowl.ball.new"],CustomName:{text:"\u00a7e1号球",bold:true},CustomNameVisible:true,AgeLocked:true,Size:0,from_bucket:true,PersistenceRequired:true,Silent:true,DeathLootTable:"minecraft:empty",equipment:{body:{count:1,id:"minecraft:hay_block"}}}
execute if score bowl.phase board matches 4 unless score bowl.pass board matches 1 run execute in overworld run summon minecraft:sulfur_cube 683 -58 -220 {Tags:["ballgame.bowl","bowl.ball","bowl.ball.await","bowl.ball.new"],CustomName:{text:"\u00a7e2号球",bold:true},CustomNameVisible:true,AgeLocked:true,Size:0,from_bucket:true,PersistenceRequired:true,Silent:true,DeathLootTable:"minecraft:empty",equipment:{body:{count:1,id:"minecraft:hay_block"}}}
scoreboard players operation bowl.cur.pid board = @s bowl.pid
execute in overworld as @e[type=sulfur_cube,tag=bowl.ball.new] run scoreboard players operation @s bowl.owner = bowl.cur.pid board
execute store result storage minecraft:temp bowl_label.pid int 1 run scoreboard players get @s bowl.pid
execute in overworld run summon minecraft:text_display 683 -57.4 -220 {Tags:["ballgame.bowl","bowl.label","bowl.label.new","bowl.ball.await"],text:"",alignment:"center",billboard:"center",background:0,see_through:true,transformation:{translation:[0f,0.8f,0f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute in overworld as @e[type=text_display,tag=bowl.label.new,limit=1] run function minecraft:ballgame/bowls/ball/label with storage minecraft:temp bowl_label
execute in overworld as @e[type=text_display,tag=bowl.label.new,limit=1] at @s run ride @s mount @e[type=sulfur_cube,tag=bowl.ball.new,limit=1]
execute in overworld run tag @e[type=sulfur_cube,tag=bowl.ball.new] remove bowl.ball.new
execute in overworld run tag @e[type=text_display,tag=bowl.label.new] remove bowl.label.new
