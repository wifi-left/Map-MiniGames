##
## 激流回旋：调试给玩家补发统一装备
## 用法：/execute as <玩家> run function riptide/debug/give_kit
##
execute unless entity @s run return run tellraw @s ["§c[激流回旋调试] 需要指定玩家执行。"]
function minecraft:riptide/kit/give
tellraw @s ["§a[激流回旋调试] 已补发激流三叉戟 I/II 与深海探索者 III 靴子。"]
