##
## 阳光守卫战：每轮时长设置告示牌（点击执行，执行位置为告示牌 ~ ~ ~）
## 循环 180/240/300/360/420/480（默认 240），仅管理员且仅空闲（state=0）可设置
##
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score sunward.state state matches 0 run return run tellraw @s ["§c阳光守卫战已开始，当前不能设置每轮时长。"]
execute unless score sunward.state state matches 0 run return 0

playsound ui.button.click player @s ~ ~ ~ 1 1 1
scoreboard players operation sunward.setting.tmp board = sunward.limit board
execute if score sunward.setting.tmp board matches 180 run scoreboard players set sunward.limit board 240
execute if score sunward.setting.tmp board matches 240 run scoreboard players set sunward.limit board 300
execute if score sunward.setting.tmp board matches 300 run scoreboard players set sunward.limit board 360
execute if score sunward.setting.tmp board matches 360 run scoreboard players set sunward.limit board 420
execute if score sunward.setting.tmp board matches 420 run scoreboard players set sunward.limit board 480
execute if score sunward.setting.tmp board matches 480 run scoreboard players set sunward.limit board 180
execute unless score sunward.limit board matches 180 unless score sunward.limit board matches 240 unless score sunward.limit board matches 300 unless score sunward.limit board matches 360 unless score sunward.limit board matches 420 unless score sunward.limit board matches 480 run scoreboard players set sunward.limit board 240

execute if score sunward.limit board matches 180 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"3 分钟","color":"aqua","bold":true}]
execute if score sunward.limit board matches 240 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"4 分钟","color":"aqua","bold":true}]
execute if score sunward.limit board matches 300 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"5 分钟","color":"aqua","bold":true}]
execute if score sunward.limit board matches 360 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"6 分钟","color":"aqua","bold":true}]
execute if score sunward.limit board matches 420 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"7 分钟","color":"aqua","bold":true}]
execute if score sunward.limit board matches 480 run data modify block ~ ~ ~ front_text.messages[1] set value [{"text":"8 分钟","color":"aqua","bold":true}]
data merge block ~ ~ ~ {allow_op_features:1b}
tellraw @s ["§a[阳光守卫战] 每轮时长已设为 ",{"score":{"name":"sunward.limit","objective":"board"}}," 秒（下一场生效）。"]
