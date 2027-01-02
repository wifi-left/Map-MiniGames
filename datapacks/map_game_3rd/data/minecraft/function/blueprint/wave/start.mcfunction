##
## 蓝图筑造：正式开始当前波次（计时归零、建立档案、发材料）
##
scoreboard players set blueprint.state state 3
scoreboard players add blueprint.wave board 1
scoreboard players set blueprint.elapsed board 0
scoreboard players operation blueprint.time board = blueprint.limit board
scoreboard players set blueprint.tmp.20 temp 20
scoreboard players operation blueprint.time board *= blueprint.tmp.20 temp

execute as @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/wave/start_player

title @a[team=blueprint] title [{"text":"第 ","color":"gold","bold":true},{"score":{"name":"blueprint.wave","objective":"board"},"color":"yellow","bold":true},{"text":" 波开始！","color":"gold","bold":true}]
title @a[team=blueprint] subtitle {"text":"照着参考区复刻样板！","color":"yellow"}
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1 1
