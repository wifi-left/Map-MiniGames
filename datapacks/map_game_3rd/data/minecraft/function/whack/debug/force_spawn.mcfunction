##
## 打地鼠：调试强制在指定洞口生成指定类型目标
## 用法：/function whack/debug/force_spawn {slot:1,type:1}
## slot 1..16（4×4 洞口编号）；type 1普通 2金色 3炸弹
##
$scoreboard players set whack.tmp.slot board $(slot)
$scoreboard players set whack.tmp.type board $(type)
scoreboard players set whack.setting.valid board 1
execute unless score whack.tmp.slot board matches 1..16 run scoreboard players set whack.setting.valid board 0
execute unless score whack.tmp.type board matches 1..3 run scoreboard players set whack.setting.valid board 0
execute if score whack.setting.valid board matches 0 run return run tellraw @s ["§c[打地鼠调试] 洞口需为 1..16，类型需为 1(普通)/2(金色)/3(炸弹)。"]
execute unless score whack.state state matches 3 run return run tellraw @s ["§c[打地鼠调试] 仅对局进行中可强制生成目标。"]
# 若该洞口已有目标先清除，再按指定类型生成
function minecraft:whack/slot/despawn
function minecraft:whack/spawn/target
$tellraw @s ["§a[打地鼠调试] 已在洞口 $(slot) 强制生成类型 $(type) 的目标。"]
