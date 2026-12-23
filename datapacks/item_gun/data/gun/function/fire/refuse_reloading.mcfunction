# 补弹中尝试开火：写回物品抵消消耗并提示
execute in overworld run item replace entity @s weapon.mainhand from block 0 -64 0 container.0
title @s actionbar [{"text":"枪械填充弹药中...","color":"red"}]
execute at @s run playsound block.chest.locked player @s ~ ~ ~ 1 2 1
return 0
