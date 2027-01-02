##
## 工坊大师：正式开始当前波次（计时归零、建立档案）
##
scoreboard players set workshop.state state 3
scoreboard players add workshop.wave board 1
scoreboard players set workshop.elapsed board 0
scoreboard players operation workshop.time board = workshop.limit board
scoreboard players set workshop.tmp.20 temp 20
scoreboard players operation workshop.time board *= workshop.tmp.20 temp

execute as @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/wave/start_player

title @a[team=workshop] title [{"text":"第 ","color":"gold","bold":true},{"score":{"name":"workshop.wave","objective":"board"},"color":"yellow","bold":true},{"text":" 波开始！","color":"gold","bold":true}]
title @a[team=workshop] subtitle {"text":"看展示台订单，加工并到交付台右键提交！","color":"yellow"}
execute as @a[team=workshop,scores={workshop.slot=0..15}] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
