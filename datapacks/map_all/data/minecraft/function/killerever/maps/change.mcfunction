##
## 密室杀手：地图切换（点击设置告示牌时执行，位置在告示牌处，所以用 ~ ~ ~）
## killer.map state：0 = 随机，1 = Trial Chambers（旧地图），2 = 巨树度假村（新地图），3 = 雪山村庄，4 = 碑谷
##

## 检测是否禁止设置
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1

# 未设置过时先归零，避免第一次点击跳过「随机」
execute unless score killer.map state matches 0..4 run scoreboard players set killer.map state 0
scoreboard players add killer.map state 1
execute if score killer.map state matches 5.. run scoreboard players set killer.map state 0

execute if score killer.map state matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"> 随机选择 <","color":"gold"}
execute if score killer.map state matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"Trial Chambers","color":"aqua"}
execute if score killer.map state matches 2 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"巨树度假村","color":"aqua"}
execute if score killer.map state matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"雪山村庄","color":"aqua"}
execute if score killer.map state matches 4 run data modify block ~ ~ ~ front_text.messages[1] set value {"text":"碑谷","color":"aqua"}
data merge block ~ ~ ~ {allow_op_features:1b}
