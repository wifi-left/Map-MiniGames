##
## 节日游戏：时长设置告示牌（点击执行，执行位置为告示牌）
## 两模式共用同一块告示牌；循环切换 短/中/长/超长 档位，按当前模式换算秒数
## 春节：短 60 / 中 90 / 长 120 / 超长 180；元旦：短 120 / 中 180 / 长 240 / 超长 300
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score festival.state state matches 0 run return run tellraw @s ["§c节日游戏已开始，当前不能设置时长。"]
execute unless score festival.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation festival.setting.tmp board = festival.time.setting board
execute if score festival.setting.tmp board matches 0 run scoreboard players set festival.time.setting board 1
execute if score festival.setting.tmp board matches 1 run scoreboard players set festival.time.setting board 2
execute if score festival.setting.tmp board matches 2 run scoreboard players set festival.time.setting board 3
execute if score festival.setting.tmp board matches 3 run scoreboard players set festival.time.setting board 0
execute unless score festival.time.setting board matches 0..3 run scoreboard players set festival.time.setting board 1
function minecraft:festival/calc_limit

# 告示牌第二行只显示档位文字（短/中/长/超长）；切换模式后无需刷新牌面
execute if score festival.time.setting board matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"短",color:"aqua",bold:true}]
execute if score festival.time.setting board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"中",color:"aqua",bold:true}]
execute if score festival.time.setting board matches 2 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"长",color:"aqua",bold:true}]
execute if score festival.time.setting board matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"超长",color:"aqua",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
execute if score festival.mode board matches 0 run tellraw @s ["§a[节日游戏] 春节·红包雨 时长档位已切换，当前为 ",{"score":{"name":"festival.limit","objective":"board"}}," 秒（下一场生效）。"]
execute if score festival.mode board matches 1 run tellraw @s ["§a[节日游戏] 元旦·烟花大战 时长档位已切换，当前为 ",{"score":{"name":"festival.limit","objective":"board"}}," 秒（下一场生效）。"]
