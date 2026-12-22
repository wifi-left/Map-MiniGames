##
## 幽匿潜行：每局时长设置告示牌（点击执行，执行位置为告示牌）
## 循环切换 120/180/240/300 秒（默认 240），并以 ~ ~ ~ 就地刷新告示牌第二行文本
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score sculk.state state matches 0 run return run tellraw @s ["§c幽匿潜行已开始，当前不能设置每局时长。"]
execute unless score sculk.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation sculk.setting.tmp board = sculk.limit board
execute if score sculk.setting.tmp board matches 120 run scoreboard players set sculk.limit board 180
execute if score sculk.setting.tmp board matches 180 run scoreboard players set sculk.limit board 240
execute if score sculk.setting.tmp board matches 240 run scoreboard players set sculk.limit board 300
execute if score sculk.setting.tmp board matches 300 run scoreboard players set sculk.limit board 120
execute unless score sculk.limit board matches 120 unless score sculk.limit board matches 180 unless score sculk.limit board matches 240 unless score sculk.limit board matches 300 run scoreboard players set sculk.limit board 240

execute if score sculk.limit board matches 120 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"120 秒",color:"aqua",bold:true}]
execute if score sculk.limit board matches 180 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"180 秒",color:"aqua",bold:true}]
execute if score sculk.limit board matches 240 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"240 秒",color:"aqua",bold:true}]
execute if score sculk.limit board matches 300 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"300 秒",color:"aqua",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[幽匿潜行] 每局时长已设为 ",{"score":{"name":"sculk.limit","objective":"board"},"color":"yellow"},{"text":" 秒（下一场生效）。","color":"green"}]
