##
## 掉落：每局时长设置告示牌（点击执行，执行位置为告示牌）
## 循环切换 60/90/120/180 秒（默认 120），并以 ~ ~ ~ 就地刷新告示牌第二行文本
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score platform_drop.state state matches 0 run return run tellraw @s ["§c掉落已开始，当前不能设置每局时长。"]
execute unless score platform_drop.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation platform_drop.setting.tmp board = platform_drop.limit board
execute if score platform_drop.setting.tmp board matches 60 run scoreboard players set platform_drop.limit board 90
execute if score platform_drop.setting.tmp board matches 90 run scoreboard players set platform_drop.limit board 120
execute if score platform_drop.setting.tmp board matches 120 run scoreboard players set platform_drop.limit board 180
execute if score platform_drop.setting.tmp board matches 180 run scoreboard players set platform_drop.limit board 60
execute unless score platform_drop.limit board matches 60 unless score platform_drop.limit board matches 90 unless score platform_drop.limit board matches 120 unless score platform_drop.limit board matches 180 run scoreboard players set platform_drop.limit board 120

execute if score platform_drop.limit board matches 60 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"60 秒","color":"aqua","bold":true}]
execute if score platform_drop.limit board matches 90 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"90 秒","color":"aqua","bold":true}]
execute if score platform_drop.limit board matches 120 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"120 秒","color":"aqua","bold":true}]
execute if score platform_drop.limit board matches 180 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"180 秒","color":"aqua","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[掉落] 每局时长已设为 ",{"score":{"name":"platform_drop.limit","objective":"board"}}," 秒（下一场生效）。"]
