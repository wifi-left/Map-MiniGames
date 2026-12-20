##
## 兽圈争霸：清理阶段一未捕获怪物与兽圈区域掉落物/投射物（保留捕获怪进入阶段二）
##
execute in minecraft:overworld run scoreboard players reset @e[tag=ranch.mob,tag=!ranch.mob.caught] board
execute in minecraft:overworld run scoreboard players reset @e[tag=ranch.mob,tag=!ranch.mob.caught] ranch.t
execute in minecraft:overworld as @e[tag=ranch.mob,tag=!ranch.mob.caught] run team leave @s
execute in minecraft:overworld run kill @e[tag=ranch.mob,tag=!ranch.mob.caught]
execute in minecraft:overworld run function minecraft:ranch/cleanup/kill_field_loose
