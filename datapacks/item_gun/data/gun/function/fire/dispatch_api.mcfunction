# 函数 API 行为档分派：沿用调用方执行上下文（位置=发射点、朝向=发射方向）
execute if data storage gun:shot params{profile:"aoe"} run return run function gun:fire/aoe
execute if data storage gun:shot params{profile:"instant"} run return run function gun:fire/instant
execute if data storage gun:shot params{profile:"scatter"} run return run function gun:fire/scatter
execute if data storage gun:shot params{profile:"fireball"} run return run function gun:fire/fireball
execute if data storage gun:shot params{profile:"arrow"} run return run function gun:fire/arrow
execute if data storage gun:shot params{profile:"projectile"} run return run function gun:fire/projectile
# 默认直线弹（line / pierce）
function gun:fire/spawn_line
return 1
