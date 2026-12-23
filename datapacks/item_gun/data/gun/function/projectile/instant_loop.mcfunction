# 递归推进瞬时弹道（安全上限 512 个半格步 = 256 格）
execute if score #gun.instant temp matches 512.. run return 0
scoreboard players add #gun.instant temp 1
## 返回 1 = 命中/删除，返回 0 = 没命中
execute if function gun:projectile/step run return 0
execute if entity @s run function gun:projectile/instant_loop
return 1
