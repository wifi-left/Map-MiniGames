##
## 方块问答王：题数设置告示牌（点击执行，命令位置需为告示牌）
## 循环切换 5 / 10 / 15 / 20 题，并就地更新告示牌第二行
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation quizzer.setting.tmp board = quizzer.count board
execute if score quizzer.setting.tmp board matches 5 run scoreboard players set quizzer.count board 10
execute if score quizzer.setting.tmp board matches 10 run scoreboard players set quizzer.count board 15
execute if score quizzer.setting.tmp board matches 15 run scoreboard players set quizzer.count board 20
execute if score quizzer.setting.tmp board matches 20 run scoreboard players set quizzer.count board 5
execute if score quizzer.setting.tmp board matches ..4 run scoreboard players set quizzer.count board 10
execute if score quizzer.setting.tmp board matches 21.. run scoreboard players set quizzer.count board 10
execute if score quizzer.setting.tmp board matches 6..9 run scoreboard players set quizzer.count board 10
execute if score quizzer.setting.tmp board matches 11..14 run scoreboard players set quizzer.count board 10
execute if score quizzer.setting.tmp board matches 16..19 run scoreboard players set quizzer.count board 10

execute if score quizzer.count board matches 5 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"题数：5 题",color:"yellow",bold:true}]
execute if score quizzer.count board matches 10 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"题数：10 题",color:"yellow",bold:true}]
execute if score quizzer.count board matches 15 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"题数：15 题",color:"yellow",bold:true}]
execute if score quizzer.count board matches 20 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"题数：20 题",color:"yellow",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
