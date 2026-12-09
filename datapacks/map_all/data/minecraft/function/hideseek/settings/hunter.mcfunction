##
## 躲猫猫：猎人数量设置（点击告示牌执行）
## hideseek.settings.hunter state：0=自动，1..15=手动
## 会更新告示牌第二行，因此命令需以告示牌为执行位置。
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
execute unless score hideseek.settings.hunter state matches 0..15 run scoreboard players set hideseek.settings.hunter state 0

# 用副本推进一档，避免一次改多
scoreboard players operation hideseek.setting.tmp board = hideseek.settings.hunter state
execute if score hideseek.setting.tmp board matches 0 run scoreboard players set hideseek.settings.hunter state 1
execute if score hideseek.setting.tmp board matches 1 run scoreboard players set hideseek.settings.hunter state 2
execute if score hideseek.setting.tmp board matches 2 run scoreboard players set hideseek.settings.hunter state 3
execute if score hideseek.setting.tmp board matches 3 run scoreboard players set hideseek.settings.hunter state 4
execute if score hideseek.setting.tmp board matches 4 run scoreboard players set hideseek.settings.hunter state 5
execute if score hideseek.setting.tmp board matches 5 run scoreboard players set hideseek.settings.hunter state 6
execute if score hideseek.setting.tmp board matches 6 run scoreboard players set hideseek.settings.hunter state 7
execute if score hideseek.setting.tmp board matches 7 run scoreboard players set hideseek.settings.hunter state 8
execute if score hideseek.setting.tmp board matches 8 run scoreboard players set hideseek.settings.hunter state 9
execute if score hideseek.setting.tmp board matches 9 run scoreboard players set hideseek.settings.hunter state 10
execute if score hideseek.setting.tmp board matches 10 run scoreboard players set hideseek.settings.hunter state 11
execute if score hideseek.setting.tmp board matches 11 run scoreboard players set hideseek.settings.hunter state 12
execute if score hideseek.setting.tmp board matches 12 run scoreboard players set hideseek.settings.hunter state 13
execute if score hideseek.setting.tmp board matches 13 run scoreboard players set hideseek.settings.hunter state 14
execute if score hideseek.setting.tmp board matches 14 run scoreboard players set hideseek.settings.hunter state 15
execute if score hideseek.setting.tmp board matches 15 run scoreboard players set hideseek.settings.hunter state 0

execute if score hideseek.settings.hunter state matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"自动",color:"light_purple",bold:true}]
execute if score hideseek.settings.hunter state matches 1.. run data modify block ~ ~ ~ front_text.messages[1] set value [{"score":{"objective":"state","name":"hideseek.settings.hunter"},"color":"gold"},{"text":" 名",color:"white","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
# tellraw @s ["§b[躲猫猫] §f猎人数量：",{"score":{"objective":"state","name":"hideseek.settings.hunter"},"color":"gold"}," §7(0=自动，1..15=手动；至少保留 1 个躲藏者)"]
