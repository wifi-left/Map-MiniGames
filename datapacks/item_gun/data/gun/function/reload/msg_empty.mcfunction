# 无匹配子弹
title @s actionbar [{text:"无法填充：背包中子弹不足。",color:red}]
execute at @s run playsound block.chest.locked player @s ~ ~ ~ 1 2 1
return 0
