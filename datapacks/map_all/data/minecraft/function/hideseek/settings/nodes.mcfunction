##
## 躲猫猫：节点数量设置（点击告示牌执行）
## hideseek.settings.nodes state：0=自动，3/4/5/6=手动
## 会更新告示牌第二行，因此命令需以告示牌为执行位置。
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
execute unless score hideseek.settings.nodes state matches 0..6 run scoreboard players set hideseek.settings.nodes state 0
execute if score hideseek.settings.nodes state matches 1..2 run scoreboard players set hideseek.settings.nodes state 0

scoreboard players operation hideseek.setting.tmp board = hideseek.settings.nodes state
execute if score hideseek.setting.tmp board matches 0 run scoreboard players set hideseek.settings.nodes state 3
execute if score hideseek.setting.tmp board matches 3 run scoreboard players set hideseek.settings.nodes state 4
execute if score hideseek.setting.tmp board matches 4 run scoreboard players set hideseek.settings.nodes state 5
execute if score hideseek.setting.tmp board matches 5 run scoreboard players set hideseek.settings.nodes state 6
execute if score hideseek.setting.tmp board matches 6 run scoreboard players set hideseek.settings.nodes state 0

execute if score hideseek.settings.nodes state matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"自动",color:"light_purple",bold:true}]
execute if score hideseek.settings.nodes state matches 3.. run data modify block ~ ~ ~ front_text.messages[1] set value [{"score":{"objective":"state","name":"hideseek.settings.nodes"},"color":"gold"},{"text":" 个",color:"white","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
# tellraw @s ["§b[躲猫猫] §f启用节点数：",{"score":{"objective":"state","name":"hideseek.settings.nodes"},"color":"gold"}," §7(0=自动，3..6=手动)"]
