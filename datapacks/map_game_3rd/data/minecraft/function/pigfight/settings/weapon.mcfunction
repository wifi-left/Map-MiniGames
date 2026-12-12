playsound ui.button.click player @s ~ ~ ~ 1 1 1
## 检测是否禁止设置
scoreboard players set tmp.canset board 0
execute store result score tmp.canset board run function admin/setting/canset
execute if score tmp.canset board matches 0 run tellraw @s ["§c游戏仅管理员可以设定游戏选项。\n§7如果您是管理员，您可以在大厅设置中切换模式。"]
execute if score tmp.canset board matches 0 run playsound block.anvil.land player @s ~ ~ ~ 1 1 0
execute if score tmp.canset board matches 0 run return 0

scoreboard players add pigfight.settings.weapon state 1
execute if score pigfight.settings.weapon state matches 7.. run scoreboard players set pigfight.settings.weapon state 0

execute if score pigfight.settings.weapon state matches 0 run data modify block ~ ~ ~ front_text.messages[2] set value {text:"[ 随机 ]",color:red}
execute if score pigfight.settings.weapon state matches 1 run data modify block ~ ~ ~ front_text.messages[2] set value [{translate:"[ %s ]",color:green,with:[{text:"钻石矛",color:aqua}]}]
execute if score pigfight.settings.weapon state matches 2 run data modify block ~ ~ ~ front_text.messages[2] set value [{translate:"[ %s ]",color:green,with:[{text:"铁剑",color:aqua}]}]
execute if score pigfight.settings.weapon state matches 3 run data modify block ~ ~ ~ front_text.messages[2] set value [{translate:"[ %s ]",color:green,with:[{text:"铁斧",color:aqua}]}]
execute if score pigfight.settings.weapon state matches 4 run data modify block ~ ~ ~ front_text.messages[2] set value [{translate:"[ %s ]",color:green,with:[{text:"铁镐",color:aqua}]}]
execute if score pigfight.settings.weapon state matches 5 run data modify block ~ ~ ~ front_text.messages[2] set value [{translate:"[ %s ]",color:green,with:[{text:"弓",color:aqua}]}]
execute if score pigfight.settings.weapon state matches 6 run data modify block ~ ~ ~ front_text.messages[2] set value [{translate:"[ %s ]",color:green,with:[{text:"重锤",color:aqua}]}]