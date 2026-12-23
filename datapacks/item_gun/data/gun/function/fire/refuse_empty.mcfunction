# 空弹夹尝试开火：写回物品并提示
execute in overworld run item replace entity @s weapon.mainhand from block 0 -64 0 container.0
title @s actionbar [{"text":"你的子弹不足。请使用","color":"red"},{"keybind":"key.swapOffhand","color":"gold"},{"text":"填充子弹。","color":"red"}]
execute at @s run playsound entity.player.teleport player @s ~ ~ ~ 1 0 1
return 0
