##
## 节日游戏：模式切换告示牌（点击执行，执行位置为告示牌）
## 循环切换 春节·红包雨(0) / 元旦·烟花大战(1)，并就地刷新告示牌第二行
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

# 游戏开始后（加载/准备/对局/结算）不能切换模式
execute unless score festival.state state matches 0 run return run tellraw @s ["§c节日游戏已开始，当前不能切换模式。"]
execute unless score festival.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation festival.setting.tmp board = festival.mode board
execute if score festival.setting.tmp board matches 0 run scoreboard players set festival.mode board 1
execute if score festival.setting.tmp board matches 1 run scoreboard players set festival.mode board 0
execute unless score festival.mode board matches 0 unless score festival.mode board matches 1 run scoreboard players set festival.mode board 0
function minecraft:festival/calc_limit

execute if score festival.mode board matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"春节·红包雨",color:"gold",bold:true}]
execute if score festival.mode board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"元旦·烟花大战",color:"aqua",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
execute if score festival.mode board matches 0 run tellraw @s ["§a[节日游戏] 模式已设为 春节·红包雨（当前时长 ",{"score":{"name":"festival.limit","objective":"board"}}," 秒，下一场生效）。"]
execute if score festival.mode board matches 1 run tellraw @s ["§a[节日游戏] 模式已设为 元旦·烟花大战（当前时长 ",{"score":{"name":"festival.limit","objective":"board"}}," 秒，下一场生效）。"]
