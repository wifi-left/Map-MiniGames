##
## 工坊大师：每波时长设置告示牌（点击执行，命令位置需为告示牌）
## 循环切换 60/90/120/180/240/300/360/420/480/540/600 秒（默认 120），并以 ~ ~ ~ 就地刷新告示牌第二行文本
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation workshop.setting.tmp board = workshop.limit board
execute if score workshop.setting.tmp board matches 60 run scoreboard players set workshop.limit board 90
execute if score workshop.setting.tmp board matches 90 run scoreboard players set workshop.limit board 120
execute if score workshop.setting.tmp board matches 120 run scoreboard players set workshop.limit board 180
execute if score workshop.setting.tmp board matches 180 run scoreboard players set workshop.limit board 240
execute if score workshop.setting.tmp board matches 240 run scoreboard players set workshop.limit board 300
execute if score workshop.setting.tmp board matches 300 run scoreboard players set workshop.limit board 360
execute if score workshop.setting.tmp board matches 360 run scoreboard players set workshop.limit board 420
execute if score workshop.setting.tmp board matches 420 run scoreboard players set workshop.limit board 480
execute if score workshop.setting.tmp board matches 480 run scoreboard players set workshop.limit board 540
execute if score workshop.setting.tmp board matches 540 run scoreboard players set workshop.limit board 600
execute if score workshop.setting.tmp board matches 600 run scoreboard players set workshop.limit board 60
execute unless score workshop.limit board matches 60 unless score workshop.limit board matches 90 unless score workshop.limit board matches 120 unless score workshop.limit board matches 180 unless score workshop.limit board matches 240 unless score workshop.limit board matches 300 unless score workshop.limit board matches 360 unless score workshop.limit board matches 420 unless score workshop.limit board matches 480 unless score workshop.limit board matches 540 unless score workshop.limit board matches 600 run scoreboard players set workshop.limit board 120

execute if score workshop.limit board matches 60 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"60 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 90 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"90 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 120 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"120 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 180 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"180 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 240 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"240 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 300 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"300 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 360 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"360 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 420 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"420 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 480 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"480 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 540 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"540 秒",color:"aqua",bold:true}]
execute if score workshop.limit board matches 600 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"600 秒",color:"aqua",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[工坊大师] 每波时长已设为 ",{"score":{"name":"workshop.limit","objective":"board"}}," 秒（下一波生效）。"]
