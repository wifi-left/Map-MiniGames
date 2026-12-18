##
## 盲盒拍卖会：初始金币设置告示牌（点击执行，命令位置需为告示牌）
## 循环切换 50 / 100 / 150 / 200 / 300 / 500 金币，并就地更新告示牌第二行
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation auction.setting.tmp board = auction.default_gold board
execute if score auction.setting.tmp board matches 50 run scoreboard players set auction.default_gold board 100
execute if score auction.setting.tmp board matches 100 run scoreboard players set auction.default_gold board 150
execute if score auction.setting.tmp board matches 150 run scoreboard players set auction.default_gold board 200
execute if score auction.setting.tmp board matches 200 run scoreboard players set auction.default_gold board 300
execute if score auction.setting.tmp board matches 300 run scoreboard players set auction.default_gold board 500
execute if score auction.setting.tmp board matches 500 run scoreboard players set auction.default_gold board 50
execute unless score auction.setting.tmp board matches 50 unless score auction.setting.tmp board matches 100 unless score auction.setting.tmp board matches 150 unless score auction.setting.tmp board matches 200 unless score auction.setting.tmp board matches 300 unless score auction.setting.tmp board matches 500 run scoreboard players set auction.default_gold board 100

execute if score auction.default_gold board matches 50 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"50 金币",color:"gold",bold:true}]
execute if score auction.default_gold board matches 100 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"100 金币",color:"gold",bold:true}]
execute if score auction.default_gold board matches 150 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"150 金币",color:"gold",bold:true}]
execute if score auction.default_gold board matches 200 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"200 金币",color:"gold",bold:true}]
execute if score auction.default_gold board matches 300 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"300 金币",color:"gold",bold:true}]
execute if score auction.default_gold board matches 500 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"500 金币",color:"gold",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
