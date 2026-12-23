# 瞬时弹道：生成弹丸后在当前 tick 内完成全程步进、命中与清理
execute unless data storage gun:shot {source:"api"} at @s anchored eyes rotated as @s run function gun:fire/spawn_pellet
execute if data storage gun:shot {source:"api"} run function gun:fire/spawn_pellet
execute as @e[tag=gun.new,type=marker] at @s run function gun:projectile/instant
tag @e[tag=gun.new,type=marker] remove gun.new
return 1
