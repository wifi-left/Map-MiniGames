# 随机事件间隔告示牌设置函数
# 档位：0 自动（默认）/ 1 30s / 2 60s / 3 90s / 4 关闭
playsound ui.button.click player @s ~ ~ ~ 1 1 1
## 检测是否禁止设置
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

execute unless score pillar.event.state state matches 0.. run scoreboard players set pillar.event.state state 0
scoreboard players add pillar.event.state state 1
execute if score pillar.event.state state matches 5.. run scoreboard players set pillar.event.state state 0

execute if score pillar.event.state state matches 0 run data modify block ~ ~ ~ front_text.messages[2] set value {text:"[ 自动 ]",color:white}
execute if score pillar.event.state state matches 1 run data modify block ~ ~ ~ front_text.messages[2] set value {text:"[ 30s ]",color:green}
execute if score pillar.event.state state matches 2 run data modify block ~ ~ ~ front_text.messages[2] set value {text:"[ 60s ]",color:aqua}
execute if score pillar.event.state state matches 3 run data modify block ~ ~ ~ front_text.messages[2] set value {text:"[ 90s ]",color:light_purple}
execute if score pillar.event.state state matches 4 run data modify block ~ ~ ~ front_text.messages[2] set value {text:"[ 关闭 ]",color:red}
