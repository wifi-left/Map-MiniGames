##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# 手动选队：随机（清掉已选择的队伍，开局按随机分配）
playsound ui.button.click player @s ~ ~ ~ 1 1 1
execute if score bw.custom_team board matches 1 run tellraw @s ["§c目前设置已禁用自定义队伍"]
execute if score bw.custom_team board matches 1 run return 0
execute as @s[tag=GLOBAL.SPEC] run tellraw @s ["§c您处于旁观者模式，无法选择队伍！"]
execute as @s[tag=GLOBAL.SPEC] run return 0

scoreboard players reset @s bw.team
tellraw @s ["§b您选择了§7随机队伍§b。"]
execute if score bw.state state matches -3..0 run title @s actionbar ["\u00a7b\u00a7l您选择的队伍：§7随机"]
