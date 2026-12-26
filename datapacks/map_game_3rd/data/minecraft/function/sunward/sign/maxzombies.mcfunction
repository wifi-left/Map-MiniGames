##
## 阳光守卫战：同屏怪物上限设置告示牌（点击执行，执行位置为告示牌 ~ ~ ~）
## 循环 40/60/80/100/120（默认 40），仅管理员且仅空闲（state=0）可设置
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score sunward.state state matches 0 run return run tellraw @s ["§c阳光守卫战已开始，当前不能设置怪物上限。"]
execute unless score sunward.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation sunward.setting.tmp board = sunward.cfg.maxzombies board
execute if score sunward.setting.tmp board matches 40 run scoreboard players set sunward.cfg.maxzombies board 60
execute if score sunward.setting.tmp board matches 60 run scoreboard players set sunward.cfg.maxzombies board 80
execute if score sunward.setting.tmp board matches 80 run scoreboard players set sunward.cfg.maxzombies board 100
execute if score sunward.setting.tmp board matches 100 run scoreboard players set sunward.cfg.maxzombies board 120
execute if score sunward.setting.tmp board matches 120 run scoreboard players set sunward.cfg.maxzombies board 40
execute unless score sunward.cfg.maxzombies board matches 40 unless score sunward.cfg.maxzombies board matches 60 unless score sunward.cfg.maxzombies board matches 80 unless score sunward.cfg.maxzombies board matches 100 unless score sunward.cfg.maxzombies board matches 120 run scoreboard players set sunward.cfg.maxzombies board 40

execute if score sunward.cfg.maxzombies board matches 40 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"上限 40","color":"red","bold":true}]
execute if score sunward.cfg.maxzombies board matches 60 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"上限 60","color":"red","bold":true}]
execute if score sunward.cfg.maxzombies board matches 80 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"上限 80","color":"red","bold":true}]
execute if score sunward.cfg.maxzombies board matches 100 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"上限 100","color":"red","bold":true}]
execute if score sunward.cfg.maxzombies board matches 120 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"上限 120","color":"red","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[阳光守卫战] 同屏怪物上限已设为 ",{"score":{"name":"sunward.cfg.maxzombies","objective":"board"}},"（下一场生效）。"]
