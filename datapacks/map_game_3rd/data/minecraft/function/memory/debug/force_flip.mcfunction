##
## 记忆配对：调试强制翻开指定牌（仅移除盖牌方块展示，不改卡牌状态）
## 用法：/function memory/debug/force_flip {card:1}
##
$scoreboard players set memory.tmp.i board $(card)
scoreboard players set memory.setting.valid board 0
execute if score memory.tmp.i board matches 1..16 run scoreboard players set memory.setting.valid board 1
execute if score memory.setting.valid board matches 0 run return run tellraw @s ["§c[记忆配对调试] 卡牌编号需为 1..16。"]
function minecraft:memory/card/uncover
$tellraw @s ["§a[记忆配对调试] 已翻开牌 $(card)。"]
