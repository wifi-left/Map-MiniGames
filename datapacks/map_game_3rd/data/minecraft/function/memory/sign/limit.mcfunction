##
## 记忆配对：单轮翻牌限时设置告示牌（点击执行，命令位置需为告示牌）
## 循环切换 30 / 60 / 90 / 120 秒，并就地刷新告示牌第二行；仅管理员、仅游戏空闲时可设置
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score memory.state state matches 0 run return run tellraw @s ["§c记忆配对已开始，当前不能设置翻牌限时。"]
execute unless score memory.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation memory.setting.tmp board = memory.limit board
execute if score memory.setting.tmp board matches 30 run scoreboard players set memory.limit board 60
execute if score memory.setting.tmp board matches 60 run scoreboard players set memory.limit board 90
execute if score memory.setting.tmp board matches 90 run scoreboard players set memory.limit board 120
execute if score memory.setting.tmp board matches 120 run scoreboard players set memory.limit board 30
execute unless score memory.limit board matches 30 unless score memory.limit board matches 60 unless score memory.limit board matches 90 unless score memory.limit board matches 120 run scoreboard players set memory.limit board 60

execute if score memory.limit board matches 30 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"30 秒","color":"aqua","bold":true}]
execute if score memory.limit board matches 60 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"60 秒","color":"aqua","bold":true}]
execute if score memory.limit board matches 90 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"90 秒","color":"aqua","bold":true}]
execute if score memory.limit board matches 120 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"120 秒","color":"aqua","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[记忆配对] 单轮翻牌限时已设为 ",{"score":{"name":"memory.limit","objective":"board"}}," 秒（下一场生效）。"]
