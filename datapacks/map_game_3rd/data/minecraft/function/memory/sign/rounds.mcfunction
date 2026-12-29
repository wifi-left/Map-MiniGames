##
## 记忆配对：每人轮数设置告示牌（点击执行，命令位置需为告示牌）
## 循环切换 1 / 2 / 3 轮，并就地刷新告示牌第二行；仅管理员、仅游戏空闲时可设置
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score memory.state state matches 0 run return run tellraw @s ["§c记忆配对已开始，当前不能设置每人轮数。"]
execute unless score memory.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation memory.setting.tmp board = memory.rounds board
execute if score memory.setting.tmp board matches 1 run scoreboard players set memory.rounds board 2
execute if score memory.setting.tmp board matches 2 run scoreboard players set memory.rounds board 3
execute if score memory.setting.tmp board matches 3 run scoreboard players set memory.rounds board 1
execute unless score memory.rounds board matches 1..3 run scoreboard players set memory.rounds board 1

execute if score memory.rounds board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"每人 1 轮","color":"yellow","bold":true}]
execute if score memory.rounds board matches 2 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"每人 2 轮","color":"yellow","bold":true}]
execute if score memory.rounds board matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"每人 3 轮","color":"yellow","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[记忆配对] 每人轮数已设为 ",{"score":{"name":"memory.rounds","objective":"board"}}," 轮（下一场生效）。"]
