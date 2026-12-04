##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
playsound ui.button.click player @s ~ ~ ~ 1 1 1
execute if score bw.custom_team board matches 1 run tellraw @s ["§c目前设置已禁用自定义队伍"]
execute if score bw.custom_team board matches 1 run return 0
execute as @s[tag=GLOBAL.SPEC] run tellraw @s ["§c您处于旁观者模式，无法选择队伍！"]
execute as @s[tag=GLOBAL.SPEC] run return 0
# 只有 8 队模式 / 满编模式才能选新增的 4 支队伍
execute unless score bw.teamcount state matches 8 unless score bw.teamcount state matches -1 run tellraw @s ["§c当前不是 8 队伍模式/满编模式，此队伍无法加入。"]
execute unless score bw.teamcount state matches 8 unless score bw.teamcount state matches -1 run return 0

execute if score @s bw.team matches 5 run tellraw @s ["§b您已经加入过这个队伍了。"]
execute if score @s bw.team matches 5 run return 0

function minecraft:bedwars/before/count_sel_team_players

execute if score bw.orange.1 tick >= bw.wait.perteammax tick run tellraw @s ["§c您无法加入此队伍：队伍已满。"]
execute if score bw.orange.1 tick >= bw.wait.perteammax tick run return 0

scoreboard players set @s bw.team 5
tellraw @s ["§b您加入了§6橙队"]
tellraw @s ["§e温馨提醒：§7如果地图队伍不支持八队，开局会按地图实际支持的队伍数重新随机分配。"]
execute if score bw.state state matches -3..0 run title @s actionbar ["\u00a7b\u00a7l您选择的队伍：§6橙队"]
