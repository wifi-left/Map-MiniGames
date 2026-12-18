
##
## 方块扫雷：每人回合数设置告示牌（点击执行，命令位置需为告示牌）
## 循环切换 1 / 2 / 3 回合，并就地更新告示牌第二行
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["\u00a7c游戏仅管理员可以设定游戏选项。\n\u00a77如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation sweeper.setting.tmp board = sweeper.rounds board
execute if score sweeper.setting.tmp board matches 1 run scoreboard players set sweeper.rounds board 2
execute if score sweeper.setting.tmp board matches 2 run scoreboard players set sweeper.rounds board 3
execute if score sweeper.setting.tmp board matches 3 run scoreboard players set sweeper.rounds board 1
execute unless score sweeper.setting.tmp board matches 1..3 run scoreboard players set sweeper.rounds board 1

execute if score sweeper.rounds board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"每人 1 回合",color:"yellow",bold:true}]
execute if score sweeper.rounds board matches 2 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"每人 2 回合",color:"yellow",bold:true}]
execute if score sweeper.rounds board matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"每人 3 回合",color:"yellow",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
