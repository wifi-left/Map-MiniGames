# 发射行为档分派：物品入口与函数 API 共用
# 函数 API 入口（source=api）沿用调用方执行位置与朝向（位置=发射点、朝向=发射方向）
execute if data storage gun:shot {source:"api"} run return run function gun:fire/dispatch_api
# say test
# 物品入口：从主手物品 gun_data 查表分发，不按枪型硬编码
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{profile:"aoe"}}}}} run return run function gun:fire/aoe
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{profile:"instant"}}}}} run return run function gun:fire/instant
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{profile:"scatter"}}}}} run return run function gun:fire/scatter
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{profile:"fireball"}}}}} run return run function gun:fire/fireball
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{profile:"arrow"}}}}} run return run function gun:fire/arrow
execute if data entity @s {SelectedItem:{components:{"minecraft:custom_data":{gun_data:{profile:"projectile"}}}}} run return run function gun:fire/projectile
# 默认直线弹（line / pierce 共用弹丸飞行，命中结算按 profile 区分穿透）
execute as @s at @s anchored eyes rotated as @s run function gun:fire/spawn_line
return 1
