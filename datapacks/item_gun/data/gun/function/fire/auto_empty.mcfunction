# 全自动空弹提示（节流）
title @s actionbar [{"text":"你的子弹不足。请使用","color":"red"},{"keybind":"key.swapOffhand","color":"gold"},{"text":"填充子弹。","color":"red"}]
execute at @s run playsound entity.player.teleport player @s ~ ~ ~ 1 0 1
scoreboard players set @s gun.cooldown 20
return 0
