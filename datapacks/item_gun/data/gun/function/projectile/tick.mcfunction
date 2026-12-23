# 每 tick 推进一枚弹丸 marker（执行者=marker）
tag @s add gun.current
# 速度（格/秒，默认 160；不限制最低速度，仅 <=0 回退默认）换算为每 tick 累加的半格步数：每 10 点前进 0.5 格
scoreboard players set #gun.speed temp 160
execute store result score #gun.speed temp run data get entity @s data.speed
execute if score #gun.speed temp matches ..0 run scoreboard players set #gun.speed temp 160
scoreboard players set #gun.acc temp 0
execute store result score #gun.acc temp run data get entity @s data.acc
scoreboard players operation #gun.acc temp += #gun.speed temp
scoreboard players set #gun.ten temp 10
scoreboard players operation #gun.steps temp = #gun.acc temp
scoreboard players operation #gun.steps temp /= #gun.ten temp
scoreboard players operation #gun.rem temp = #gun.steps temp
scoreboard players operation #gun.rem temp *= #gun.ten temp
scoreboard players operation #gun.acc temp -= #gun.rem temp
execute store result entity @s data.acc int 1 run scoreboard players get #gun.acc temp
# 逐 0.5 格子步移动与判定
execute if score #gun.steps temp matches 1.. run function gun:projectile/move_loop
execute if entity @s run tag @s remove gun.current
return 1
