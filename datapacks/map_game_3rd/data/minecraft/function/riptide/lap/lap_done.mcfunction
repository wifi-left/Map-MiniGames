##
## 激流回旋：完成一圈但尚未完赛时的提示
##
title @s title {"text":""}
title @s subtitle [{"text":"你已完成第 ","color":"gold","bold":true},{"score":{"name":"@s","objective":"number"},"color":"aqua","bold":true},{"text":" 圈","color":"gold","bold":true}]
tellraw @a[team=riptide] [{"selector":"@s","color":"aqua"},{"text":" 完成了第 ","color":"yellow"},{"score":{"name":"@s","objective":"number"},"color":"gold"},{"text":" 圈","color":"yellow"}]
playsound entity.player.levelup player @s ~ ~ ~ 1 1.2 1
