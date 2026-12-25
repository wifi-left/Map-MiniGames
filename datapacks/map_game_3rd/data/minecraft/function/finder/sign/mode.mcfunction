##
## 收集类游戏：模式设置告示牌（点击执行，执行位置为告示牌）
## 循环切换 彩蛋猎人(0) / 采蜜大作战(1)（默认彩蛋猎人），并就地刷新告示牌第二行
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

# 游戏开始后（加载/准备/对局/结算）不能切换模式
execute unless score finder.state state matches 0 run return run tellraw @s ["§c收集类游戏已开始，当前不能切换模式。"]
execute unless score finder.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation finder.setting.tmp board = finder.mode board
execute if score finder.setting.tmp board matches 0 run scoreboard players set finder.mode board 1
execute if score finder.setting.tmp board matches 1 run scoreboard players set finder.mode board 0
execute unless score finder.mode board matches 0 unless score finder.mode board matches 1 run scoreboard players set finder.mode board 0

execute if score finder.mode board matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"彩蛋猎人",color:"aqua",bold:true}]
execute if score finder.mode board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"采蜜大作战",color:"yellow",bold:true}]
data merge block ~ ~ ~ {allow_op_features:1b}
execute if score finder.mode board matches 0 run tellraw @s ["§a[收集类游戏] 模式已设为 彩蛋猎人（下一场生效）。"]
execute if score finder.mode board matches 1 run tellraw @s ["§a[收集类游戏] 模式已设为 采蜜大作战（下一场生效）。"]
