## 阳光守卫战调试：设置核心当前/最大血量（用法：/function sunward/debug/set_base_hp {hp:30}）
$scoreboard players set sunward.core.max state $(hp)
$scoreboard players set sunward.core.hp state $(hp)
$tellraw @s ["§a[调试] 核心血量已设为 $(hp)"]
function minecraft:sunward/core/refresh_text
