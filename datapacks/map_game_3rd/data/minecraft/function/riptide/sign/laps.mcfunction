##
## 激流回旋：圈数设置告示牌（点击执行，执行位置为告示牌）
## 循环切换 1/2/3/5 圈（默认 3），并以 ~ ~ ~ 就地刷新告示牌第二行文本
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score riptide.state state matches 0 run return run tellraw @s ["§c激流回旋已开始，当前不能设置圈数。"]
execute unless score riptide.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation riptide.setting.tmp board = riptide.laps board
execute if score riptide.setting.tmp board matches 1 run scoreboard players set riptide.laps board 2
execute if score riptide.setting.tmp board matches 2 run scoreboard players set riptide.laps board 3
execute if score riptide.setting.tmp board matches 3 run scoreboard players set riptide.laps board 5
execute if score riptide.setting.tmp board matches 5 run scoreboard players set riptide.laps board 1
execute unless score riptide.laps board matches 1 unless score riptide.laps board matches 2 unless score riptide.laps board matches 3 unless score riptide.laps board matches 5 run scoreboard players set riptide.laps board 3

execute if score riptide.laps board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"1 圈","color":"aqua","bold":true}]
execute if score riptide.laps board matches 2 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"2 圈","color":"aqua","bold":true}]
execute if score riptide.laps board matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"3 圈","color":"aqua","bold":true}]
execute if score riptide.laps board matches 5 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"5 圈","color":"aqua","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[激流回旋] 圈数已设为 ",{"score":{"name":"riptide.laps","objective":"board"}}," 圈（下一场生效）。"]
