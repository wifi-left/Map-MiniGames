# 为单个存活玩家生成 2 只随机生物（受全局 80 只上限限制）
execute if score pillar.mob.slots board matches ..0 run return 0
tag @e[tag=pillar.mob_rain.cur] remove pillar.mob_rain.cur
scoreboard players set tmp.spawn temp 0
execute if score pillar.mob.slots board matches 1 run scoreboard players set tmp.spawn temp 1
execute if score pillar.mob.slots board matches 2.. run scoreboard players set tmp.spawn temp 2
scoreboard players operation pillar.mob.slots board -= tmp.spawn temp

execute if score tmp.spawn temp matches 1.. run function minecraft:pillar/event/mob_rain/spawn_one
execute if score tmp.spawn temp matches 2 run function minecraft:pillar/event/mob_rain/spawn_one

# 围绕该玩家分散生成，under 39 避开 y=39~45 的屏障屋顶
execute at @s run spreadplayers ~ ~ 2 10 under 39 false @e[tag=pillar.mob_rain.cur]
tag @e[tag=pillar.mob_rain.cur] remove pillar.mob_rain.cur
