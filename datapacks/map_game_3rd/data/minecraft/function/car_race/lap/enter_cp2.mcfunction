##
## 赛车：进入检查点 2 区域（需已通过检查点 1）
##
scoreboard players set @s car.cp 2
title @s title {"text":"","color":"gold"}
title @s subtitle {"text":"检查点 2 / 2","color":"gold","bold":true}
execute at @s run playsound block.note_block.bell player @s ~ ~ ~ 1 1.6 1
