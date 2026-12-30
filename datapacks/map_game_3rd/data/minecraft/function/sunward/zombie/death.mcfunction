##
## 阳光守卫战：僵尸死亡处理（执行者 = 僵尸 @s 在僵尸位置）
## - 重生精英(type19)首次死亡半血复活；死亡爆破精英(type17)死亡时炸附近装置
## - 防守方通过 reward/sun 获得阳光奖励（地雷爆炸有 80% 造价上限），分裂僵尸分裂，清理计分与实体
##
execute store result score #sunward.d.ztype temp run data get entity @s data.sunward.ztype
execute store result score #sunward.d.zrevive temp run data get entity @s data.sunward.zrevive
execute if score #sunward.d.ztype temp matches 19 if score #sunward.d.zrevive temp matches 0 run return run function minecraft:sunward/zombie/revive
execute if score #sunward.d.ztype temp matches 17 run function minecraft:sunward/zombie/explode_death
scoreboard players set #sunward.sunreward temp 0
execute if score #sunward.d.ztype temp matches 21 run scoreboard players set #sunward.sunreward temp 132
execute if score #sunward.d.ztype temp matches 20 run scoreboard players set #sunward.sunreward temp 66
execute if score #sunward.d.ztype temp matches 16..19 run scoreboard players set #sunward.sunreward temp 39
execute if score #sunward.d.ztype temp matches 12..15 run scoreboard players set #sunward.sunreward temp 22
execute if score #sunward.d.ztype temp matches 11 run scoreboard players set #sunward.sunreward temp 88
execute if score #sunward.d.ztype temp matches 10 run scoreboard players set #sunward.sunreward temp 44
execute if score #sunward.d.ztype temp matches 3..8 run scoreboard players set #sunward.sunreward temp 22
execute if score #sunward.d.ztype temp matches 1..2 run scoreboard players set #sunward.sunreward temp 11
execute if score #sunward.d.ztype temp matches 9 run scoreboard players set #sunward.sunreward temp 11
function minecraft:sunward/reward/sun
execute if score #sunward.d.ztype temp matches 8 run function minecraft:sunward/zombie/spawn_mini
execute if score #sunward.d.ztype temp matches 8 run function minecraft:sunward/zombie/spawn_mini
execute at @s run particle minecraft:smoke ~ ~0.5 ~ 0.35 0.35 0.35 0.02 10 normal
execute at @s run playsound entity.zombie.death player @a[team=sunward] ~ ~ ~ 1 1 0
tag @e[tag=sunward.z.hit] remove sunward.z.hit
tag @e[tag=sunward.z.c1] remove sunward.z.c1
tag @e[tag=sunward.z.c2] remove sunward.z.c2
tag @e[tag=sunward.z.c3] remove sunward.z.c3
scoreboard players remove sunward.zcount board 1
kill @s
