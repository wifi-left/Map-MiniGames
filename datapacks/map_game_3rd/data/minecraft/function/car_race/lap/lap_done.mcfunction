##
## 赛车：完成一圈（尚未完赛）提示
##
title @s actionbar [{"text":"完成第 ","color":"gold"},{"score":{"name":"@s","objective":"number"},"color":"yellow"},{"text":" 圈！下一个检查点：检查点 1","color":"gold"}]
tellraw @a[team=car.play] [{"selector":"@s","color":"aqua"},{"text":" 完成了第 ","color":"green"},{"score":{"name":"@s","objective":"number"},"color":"yellow"},{"text":" 圈！","color":"green"}]
execute at @s run playsound block.note_block.pling player @s ~ ~ ~ 1 2 1
