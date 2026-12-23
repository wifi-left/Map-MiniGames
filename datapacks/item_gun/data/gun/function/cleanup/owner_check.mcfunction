# 比较 marker 缓存的枪手 UUID 与全局 #gun.t0..3
execute unless score @s gun.owner0 = #gun.t0 temp run return fail
execute unless score @s gun.owner1 = #gun.t1 temp run return fail
execute unless score @s gun.owner2 = #gun.t2 temp run return fail
execute unless score @s gun.owner3 = #gun.t3 temp run return fail
function gun:projectile/remove
return 1
