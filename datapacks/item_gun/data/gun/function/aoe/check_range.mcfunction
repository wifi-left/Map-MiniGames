# 范围伤害精确距离过滤：执行者=候选目标；不合格则移除 gun.ok 标签
scoreboard players set #gun.t0 temp 0
execute store result score #gun.t0 temp run data get entity @s Pos[0] 100
scoreboard players operation #gun.t0 temp -= #gun.ax temp
scoreboard players operation #gun.t0 temp *= #gun.t0 temp
scoreboard players set #gun.t1 temp 0
execute store result score #gun.t1 temp run data get entity @s Pos[1] 100
scoreboard players operation #gun.t1 temp -= #gun.ay temp
scoreboard players operation #gun.t1 temp *= #gun.t1 temp
scoreboard players set #gun.t2 temp 0
execute store result score #gun.t2 temp run data get entity @s Pos[2] 100
scoreboard players operation #gun.t2 temp -= #gun.az temp
scoreboard players operation #gun.t2 temp *= #gun.t2 temp
scoreboard players operation #gun.t0 temp += #gun.t1 temp
scoreboard players operation #gun.t0 temp += #gun.t2 temp
execute if score #gun.t0 temp > #gun.r2 temp run tag @s remove gun.ok
return 1
