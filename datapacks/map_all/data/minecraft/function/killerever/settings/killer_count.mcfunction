##
## 密室杀手：杀手/侦探数量设置（点击告示牌执行）
## killer.settings.killers state：0=自动，1..4=杀手/侦探对数
##
## 检测是否禁止设置
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1

execute unless score killer.settings.killers state matches 0..4 run scoreboard players set killer.settings.killers state 0
scoreboard players add killer.settings.killers state 1
execute if score killer.settings.killers state matches 5.. run scoreboard players set killer.settings.killers state 0

execute if score killer.settings.killers state matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"自动（按人数）","color":"gray"}
execute if score killer.settings.killers state matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"1 杀手 + 1 侦探","color":"aqua"}
execute if score killer.settings.killers state matches 2 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"2 杀手 + 2 侦探","color":"aqua"}
execute if score killer.settings.killers state matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"3 杀手 + 3 侦探","color":"aqua"}
execute if score killer.settings.killers state matches 4 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"4 杀手 + 4 侦探","color":"aqua"}
data merge block ~ ~ ~ {allow_op_features:1b}
