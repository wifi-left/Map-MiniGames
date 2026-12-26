##
## 阳光守卫战：每轮初始资源设置告示牌（点击执行，执行位置为告示牌 ~ ~ ~）
## 循环 25/50/75/100/125/150（默认 50），仅管理员且仅空闲（state=0）可设置
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score sunward.state state matches 0 run return run tellraw @s ["§c阳光守卫战已开始，当前不能设置初始资源。"]
execute unless score sunward.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation sunward.setting.tmp board = sunward.cfg.start board
execute if score sunward.setting.tmp board matches 25 run scoreboard players set sunward.cfg.start board 50
execute if score sunward.setting.tmp board matches 50 run scoreboard players set sunward.cfg.start board 75
execute if score sunward.setting.tmp board matches 75 run scoreboard players set sunward.cfg.start board 100
execute if score sunward.setting.tmp board matches 100 run scoreboard players set sunward.cfg.start board 125
execute if score sunward.setting.tmp board matches 125 run scoreboard players set sunward.cfg.start board 150
execute if score sunward.setting.tmp board matches 150 run scoreboard players set sunward.cfg.start board 25
execute unless score sunward.cfg.start board matches 25 unless score sunward.cfg.start board matches 50 unless score sunward.cfg.start board matches 75 unless score sunward.cfg.start board matches 100 unless score sunward.cfg.start board matches 125 unless score sunward.cfg.start board matches 150 run scoreboard players set sunward.cfg.start board 50

execute if score sunward.cfg.start board matches 25 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"初始资源 25","color":"gold","bold":true}]
execute if score sunward.cfg.start board matches 50 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"初始资源 50","color":"gold","bold":true}]
execute if score sunward.cfg.start board matches 75 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"初始资源 75","color":"gold","bold":true}]
execute if score sunward.cfg.start board matches 100 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"初始资源 100","color":"gold","bold":true}]
execute if score sunward.cfg.start board matches 125 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"初始资源 125","color":"gold","bold":true}]
execute if score sunward.cfg.start board matches 150 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"初始资源 150","color":"gold","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[阳光守卫战] 每轮初始资源已设为 ",{"score":{"name":"sunward.cfg.start","objective":"board"}},"（下一场生效）。"]
