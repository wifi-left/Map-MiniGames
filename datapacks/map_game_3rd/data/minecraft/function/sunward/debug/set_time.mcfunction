## 阳光守卫战调试：设置当前阶段剩余秒数（用法：/function sunward/debug/set_time {seconds:60}）
$scoreboard players set sunward.time board $(seconds)
$tellraw @s ["§a[调试] 剩余秒数已设为 $(seconds)"]
