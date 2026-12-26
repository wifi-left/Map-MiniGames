##
## 阳光守卫战：治疗单个僵尸 2 点生命（不超过上限；执行者 = 被治疗僵尸 @s）
##
execute if score @s sunward.hp < @s sunward.maxhp run scoreboard players add @s sunward.hp 2
execute if score @s sunward.hp > @s sunward.maxhp run scoreboard players operation @s sunward.hp = @s sunward.maxhp
execute if score @s sunward.hp <= @s sunward.maxhp run function minecraft:sunward/zombie/refresh_name
execute at @s run particle minecraft:heart ~ ~1.2 ~ 0.25 0.25 0.25 0.02 2 normal
