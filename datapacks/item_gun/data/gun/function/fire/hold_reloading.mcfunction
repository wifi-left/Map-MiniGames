# 全自动尝试开火时处于补弹状态：节流提示
execute if score @s gun.cooldown matches 1.. run return fail
scoreboard players set @s gun.cooldown 10
title @s actionbar [{"text":"枪械填充弹药中...","color":"red"}]
execute at @s run playsound block.chest.locked player @s ~ ~ ~ 1 2 1
return 0
