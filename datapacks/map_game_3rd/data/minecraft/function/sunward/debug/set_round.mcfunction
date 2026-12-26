## 阳光守卫战调试：设置当前轮次（用法：/function sunward/debug/set_round {round:1}）
$scoreboard players set sunward.round board $(round)
$tellraw @s ["§a[调试] 当前轮次已设为 $(round)"]
