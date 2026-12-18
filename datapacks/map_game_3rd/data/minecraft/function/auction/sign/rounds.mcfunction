##
## 盲盒拍卖会：轮数设置告示牌（点击执行，命令位置需为告示牌）
## 循环切换 1 / 3 / 5 / 7 / 10 / 15 / 20 轮，并就地更新告示牌第二行
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation auction.setting.tmp board = auction.rounds board
execute if score auction.setting.tmp board matches 1 run scoreboard players set auction.rounds board 3
execute if score auction.setting.tmp board matches 3 run scoreboard players set auction.rounds board 5
execute if score auction.setting.tmp board matches 5 run scoreboard players set auction.rounds board 7
execute if score auction.setting.tmp board matches 7 run scoreboard players set auction.rounds board 10
execute if score auction.setting.tmp board matches 10 run scoreboard players set auction.rounds board 15
execute if score auction.setting.tmp board matches 15 run scoreboard players set auction.rounds board 20
execute if score auction.setting.tmp board matches 20 run scoreboard players set auction.rounds board 1
execute unless score auction.setting.tmp board matches 1 unless score auction.setting.tmp board matches 3 unless score auction.setting.tmp board matches 5 unless score auction.setting.tmp board matches 7 unless score auction.setting.tmp board matches 10 unless score auction.setting.tmp board matches 15 unless score auction.setting.tmp board matches 20 run scoreboard players set auction.rounds board 5

execute if score auction.rounds board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"1 轮",color:"yellow",bold:true}]
execute if score auction.rounds board matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"3 轮",color:"yellow",bold:true}]
execute if score auction.rounds board matches 5 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"5 轮",color:"yellow",bold:true}]
execute if score auction.rounds board matches 7 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"7 轮",color:"yellow",bold:true}]
execute if score auction.rounds board matches 10 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"10 轮",color:"yellow",bold:true}]
execute if score auction.rounds board matches 15 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"15 轮",color:"yellow",bold:true}]
execute if score auction.rounds board matches 20 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"20 轮",color:"yellow",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
