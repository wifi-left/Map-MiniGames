##
## 打开「快捷开始游戏」对话框
## 对话框在 setup 时构建一次并缓存，这里直接读取缓存，不再重复构建
## 缓存位置：storage minigames:runtime_cache quickplay_dialog
##

# 缓存缺失时兜底重建（正常情况下 setup 已构建好）
execute unless data storage minigames:runtime_cache quickplay_dialog run function minecraft:lobby/quickplay/build

data modify storage minecraft:temp dialog_tmp set from storage minigames:runtime_cache quickplay_dialog
scoreboard players reset @s quickplay
scoreboard players enable @s quickplay

function minecraft:lobby/quickplay_lists_dialog_show with storage minecraft:temp
