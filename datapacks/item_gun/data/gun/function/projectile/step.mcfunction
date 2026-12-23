## 返回 1 = 命中/删除，返回 0 = 没命中
# 单次 0.5 格子步（执行者=marker）
execute unless data entity @s data.left run return run function gun:projectile/remove
scoreboard players set #gun.left temp 0
execute store result score #gun.left temp run data get entity @s data.left
execute if score #gun.left temp matches ..0 run return run function gun:projectile/remove

# 沿当前朝向移动 0.5 格
execute at @s run tp @s ^ ^ ^0.5
scoreboard players remove #gun.left temp 1
execute store result entity @s data.left int 1 run scoreboard players get #gun.left temp

# 移动后在 marker 新位置执行阻挡/目标查询与命中
execute at @s run return run function gun:projectile/after_move
# 死代码。如果能执行说明出错，直接不步进跳过。
return 1