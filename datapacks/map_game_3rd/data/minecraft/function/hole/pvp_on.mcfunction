##
## 洞洞墙：对局 120 秒后开启 PvP（仅击退，抗性提升 25 抵消伤害）
##
scoreboard players set hole.pvp.on board 1
team modify hole friendlyFire true
title @a[team=hole] title {"text":"PvP 已开启！","color":"red","bold":true}
title @a[team=hole] subtitle {"text":"仅击退 · 抗性提升 25 保护","color":"yellow"}
tellraw @a[team=hole] ["\n§c§l120 秒已到！现在允许玩家互相攻击（PvP）——仅造成击退，不造成生命伤害（抗性提升 25 保护）。\n"]
execute as @a[tag=hole.play,gamemode=adventure] at @s run playsound entity.ender_dragon.growl player @s ~ ~ ~ 1 1.2
