## 阳光守卫战调试：设置 12 格内最近装置等级（用法：以玩家执行 set_dev_lv {lv:3}；不调整生命）
$execute at @s as @e[tag=sunward.device,distance=..12,sort=nearest,limit=1] run data modify entity @s data.sunward.lvl set value $(lv)
execute at @s as @e[tag=sunward.device,distance=..12,sort=nearest,limit=1] run function minecraft:sunward/tower/refresh_text
$tellraw @s ["§a[调试] 已将 12 格内最近装置等级设为 $(lv)（需保证附近存在装置）"]
