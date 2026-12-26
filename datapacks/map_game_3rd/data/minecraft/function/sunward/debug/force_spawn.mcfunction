## 阳光守卫战调试：强制召唤指定类型/路线僵尸（用法：/function sunward/debug/force_spawn {type:1,route:1}）
$scoreboard players set #sunward.sp.type temp $(type)
$scoreboard players set #sunward.sp.route temp $(route)
scoreboard players set #sunward.sp.br temp 0
execute if score #sunward.sp.route temp matches 2 store result score #sunward.sp.br temp run random value 1..2
execute if score #sunward.sp.route temp matches 1 in minecraft:overworld positioned -668.5 -48 123.5 run function minecraft:sunward/zombie/spawn
execute if score #sunward.sp.route temp matches 2 in minecraft:overworld positioned -647.5 -48 123.5 run function minecraft:sunward/zombie/spawn
execute if score #sunward.sp.route temp matches 3 in minecraft:overworld positioned -626.5 -48 123.5 run function minecraft:sunward/zombie/spawn
$tellraw @s ["§a[调试] 已强制召唤类型 $(type) 路线 $(route) 的僵尸。"]
