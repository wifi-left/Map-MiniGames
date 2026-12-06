##
## 密室杀手：回合时限设置（点击告示牌执行）
## killer.settings.time state：3 / 5 / 8 / 10 分钟
##
## 检测是否禁止设置
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1

execute unless score killer.settings.time state matches 3..10 run scoreboard players set killer.settings.time state 5

# 用副本判断，保证一次只前进一档
scoreboard players operation killer.tmp.time board = killer.settings.time state
execute if score killer.tmp.time board matches 3 run scoreboard players set killer.settings.time state 5
execute if score killer.tmp.time board matches 5 run scoreboard players set killer.settings.time state 8
execute if score killer.tmp.time board matches 8 run scoreboard players set killer.settings.time state 10
execute if score killer.tmp.time board matches 10 run scoreboard players set killer.settings.time state 3

execute if score killer.settings.time state matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"3 分钟","color":"aqua"}
execute if score killer.settings.time state matches 5 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"5 分钟","color":"aqua"}
execute if score killer.settings.time state matches 8 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"8 分钟","color":"aqua"}
execute if score killer.settings.time state matches 10 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"10 分钟","color":"aqua"}
data merge block ~ ~ ~ {allow_op_features:1b}
