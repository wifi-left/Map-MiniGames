# 球体停稳检测：落地且水平速度低于阈值才算停稳（不考虑站立时的重力竖直速度）
tag @s remove bowl.moving
execute unless entity @s[nbt={OnGround:1b}] run tag @s add bowl.moving
scoreboard players set bowl.tmp.mx temp 0
execute store result score bowl.tmp.mx temp run data get entity @s Motion[0] 1000
execute store result score bowl.tmp.mz temp run data get entity @s Motion[2] 1000
execute unless score bowl.tmp.mx temp matches -20..20 run tag @s add bowl.moving
execute unless score bowl.tmp.mz temp matches -20..20 run tag @s add bowl.moving
