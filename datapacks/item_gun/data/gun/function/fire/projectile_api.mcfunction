# 函数 API 抛射物档：按 params.projectile_type 分发（默认火球）
execute if data storage gun:shot params{projectile_type:"arrow"} run return run function gun:fire/arrow
execute if data storage gun:shot params{projectile_type:"shulker"} run return run function gun:fire/shulker
function gun:fire/fireball
return 1
