##
## 阳光守卫战：基地核心血量设置告示牌（点击执行，执行位置为告示牌 ~ ~ ~）
## 循环 20/30/40/50/60/70/80（默认 30），仅管理员且仅空闲（state=0）可设置
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score sunward.state state matches 0 run return run tellraw @s ["§c阳光守卫战已开始，当前不能设置核心血量。"]
execute unless score sunward.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation sunward.setting.tmp board = sunward.basehp board
execute if score sunward.setting.tmp board matches 20 run scoreboard players set sunward.basehp board 30
execute if score sunward.setting.tmp board matches 30 run scoreboard players set sunward.basehp board 40
execute if score sunward.setting.tmp board matches 40 run scoreboard players set sunward.basehp board 50
execute if score sunward.setting.tmp board matches 50 run scoreboard players set sunward.basehp board 60
execute if score sunward.setting.tmp board matches 60 run scoreboard players set sunward.basehp board 70
execute if score sunward.setting.tmp board matches 70 run scoreboard players set sunward.basehp board 80
execute if score sunward.setting.tmp board matches 80 run scoreboard players set sunward.basehp board 20
execute unless score sunward.basehp board matches 20 unless score sunward.basehp board matches 30 unless score sunward.basehp board matches 40 unless score sunward.basehp board matches 50 unless score sunward.basehp board matches 60 unless score sunward.basehp board matches 70 unless score sunward.basehp board matches 80 run scoreboard players set sunward.basehp board 30

execute if score sunward.basehp board matches 20 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"核心 20 血","color":"red","bold":true}]
execute if score sunward.basehp board matches 30 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"核心 30 血","color":"red","bold":true}]
execute if score sunward.basehp board matches 40 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"核心 40 血","color":"red","bold":true}]
execute if score sunward.basehp board matches 50 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"核心 50 血","color":"red","bold":true}]
execute if score sunward.basehp board matches 60 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"核心 60 血","color":"red","bold":true}]
execute if score sunward.basehp board matches 70 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"核心 70 血","color":"red","bold":true}]
execute if score sunward.basehp board matches 80 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"核心 80 血","color":"red","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[阳光守卫战] 核心血量已设为 ",{"score":{"name":"sunward.basehp","objective":"board"}}," 血（下一场生效）。"]
