# 基础伤害结算（执行者=受击目标）；仅伤害数值使用宏，支持任意伤害值并追溯击杀归属
# 攻击者标签 gun.hit.attacker 由 gun:hit/apply 定位并在结算结束统一清理
execute if data storage gun:hit params{damage_type:"minecraft:freeze"} if entity @a[tag=gun.hit.attacker] run return run function gun:hit/damage_freeze_by with storage gun:hit params
execute if data storage gun:hit params{damage_type:"minecraft:freeze"} unless entity @a[tag=gun.hit.attacker] run return run function gun:hit/damage_freeze_at with storage gun:hit params
execute if entity @a[tag=gun.hit.attacker] run return run function gun:hit/damage_gun_by with storage gun:hit params
execute unless entity @a[tag=gun.hit.attacker] run return run function gun:hit/damage_gun_at with storage gun:hit params
return 1
