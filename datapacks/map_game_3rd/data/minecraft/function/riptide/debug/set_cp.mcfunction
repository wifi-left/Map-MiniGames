##
## 激流回旋：调试设置玩家当前检查点进度（0=未到达 1=已到达，用标签）
## 用法：/execute as <玩家> run function riptide/debug/set_cp {cp:1}
##
$scoreboard players set temp.rcp temp $(cp)
execute if score temp.rcp temp matches 1.. run tag @s add riptide.checkpoint
execute if score temp.rcp temp matches ..0 run tag @s remove riptide.checkpoint
$tellraw @s ["§a[激流回旋调试] 当前检查点进度已设为 $(cp)。"]
