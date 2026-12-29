##
## 打地鼠：调试强制清除指定洞口目标
## 用法：/function whack/debug/force_despawn {slot:1}
##
$scoreboard players set whack.tmp.slot board $(slot)
scoreboard players set whack.setting.valid board 1
execute unless score whack.tmp.slot board matches 1..16 run scoreboard players set whack.setting.valid board 0
execute if score whack.setting.valid board matches 0 run return run tellraw @s ["§c[打地鼠调试] 洞口需为 1..16。"]
function minecraft:whack/slot/despawn
$tellraw @s ["§a[打地鼠调试] 已清除洞口 $(slot) 的目标。"]
