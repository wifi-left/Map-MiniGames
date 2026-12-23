# 命中结算：执行者=当前 marker，位置=marker 当前坐标
# 把 marker 缓存参数复制到共享命中上下文
data modify storage gun:hit params set from entity @s data
# 穿透档命中全部候选；其余（直线/散射/瞬时）命中最近目标
# 返回1
execute if data entity @s {data:{profile:"pierce"}} run return run function gun:projectile/hit_pierce
# 先标记命中目标并立即移除弹丸，再做命中结算，避免同一 tick 后续步进重复命中
tag @e[tag=gun.ok,limit=1,sort=nearest] add gun.hit.target
tag @e[tag=gun.ok] remove gun.ok
function gun:projectile/remove
execute as @e[tag=gun.hit.target,limit=1] at @s run function gun:hit/apply
tag @e[tag=gun.hit.target] remove gun.hit.target
# 击中了，直接返回2结束。
return 2
