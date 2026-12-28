##
## 赛车：进入检查点 1 区域（需当前检查点进度为 0）
##
scoreboard players set @s car.cp 1
title @s title {"text":"","color":"aqua"}
title @s subtitle {"text":"检查点 1 / 2","color":"aqua","bold":true}
execute at @s run playsound block.note_block.bell player @s ~ ~ ~ 1 1.4 1
