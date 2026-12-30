##
## 工坊大师：组队人数设置告示牌（点击执行，命令位置需为告示牌）
## 循环 不组队(1) → 2人/队 → 3人/队 → 4人/队 → auto(0) → 不组队(1)，刷新 ~ ~ ~ 第二行
## 仅管理员且仅空闲（state=0）可切换
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score workshop.state state matches 0 run tellraw @s ["§c[工坊大师] 对局进行中无法切换组队设置，请回到空闲状态后再设置。"]
execute unless score workshop.state state matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute unless score workshop.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation workshop.setting.tmp board = workshop.cfg.team_size board
execute if score workshop.setting.tmp board matches 1 run scoreboard players set workshop.cfg.team_size board 2
execute if score workshop.setting.tmp board matches 2 run scoreboard players set workshop.cfg.team_size board 3
execute if score workshop.setting.tmp board matches 3 run scoreboard players set workshop.cfg.team_size board 4
execute if score workshop.setting.tmp board matches 4 run scoreboard players set workshop.cfg.team_size board 0
execute unless score workshop.setting.tmp board matches 1..4 run scoreboard players set workshop.cfg.team_size board 1

execute if score workshop.cfg.team_size board matches 1 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"不组队",color:"aqua",bold:true}]
execute if score workshop.cfg.team_size board matches 2 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"2 人/队",color:"aqua",bold:true}]
execute if score workshop.cfg.team_size board matches 3 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"3 人/队",color:"aqua",bold:true}]
execute if score workshop.cfg.team_size board matches 4 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"4 人/队",color:"aqua",bold:true}]
execute if score workshop.cfg.team_size board matches 0 run data modify block ~ ~ ~ front_text.messages[1] set value [{text:"自动",color:"light_purple",bold:true}]