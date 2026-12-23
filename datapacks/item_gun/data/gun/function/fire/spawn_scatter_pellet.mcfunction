# 宏参数：$(yaw) 水平偏转角度
$execute unless data storage gun:shot {source:"api"} at @s anchored eyes rotated as @s rotated ~$(yaw) ~ run function gun:fire/spawn_pellet
$execute if data storage gun:shot {source:"api"} rotated ~$(yaw) ~ run function gun:fire/spawn_pellet
tag @e[tag=gun.new,type=marker] remove gun.new
return 1
