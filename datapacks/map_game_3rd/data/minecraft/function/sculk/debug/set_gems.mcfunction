##
## 幽匿潜行：调试设置执行者携带宝石数
## 用法：/execute as <玩家> run function sculk/debug/set_gems {count:3}
##
$scoreboard players set @s sculk.gems $(count)
$tellraw @s ["§a[幽匿潜行调试] 携带宝石数已设为 $(count)。"]
