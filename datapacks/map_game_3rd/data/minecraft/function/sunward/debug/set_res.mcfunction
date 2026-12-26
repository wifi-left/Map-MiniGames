## 阳光守卫战调试：设置双方资源（用法：/function sunward/debug/set_res {sun:200,corrupt:200}）
$scoreboard players set sunward.sun state $(sun)
$scoreboard players set sunward.corrupt state $(corrupt)
$tellraw @s ["§a[调试] 阳光=$(sun)，腐化=$(corrupt)"]
