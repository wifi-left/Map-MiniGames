effect give @a[team=random_parkour] resistance 2 25 true
execute if score random_parkour.state state matches 2 run function minecraft:random_parkour/step/wait_start
execute if score random_parkour.state state matches 3 run function minecraft:random_parkour/step/wait_time
execute if score random_parkour.state state matches 3 run function minecraft:random_parkour/testfor
# execute in airworld run fill -57 -63 652 -135 -62 574 air

scoreboard players operation random_parkour.temp temp = random_parkour.time tick
scoreboard players set 10 board 10
scoreboard players operation random_parkour.temp temp %= 10 board
execute if score random_parkour.state state matches 3 if score random_parkour.temp temp matches 0 as @a[team=random_parkour,gamemode=adventure] at @s run loot give @s loot random_parkour/item
# 火球道具由 loot_table/random_parkour/item.json 发放：paper + consumable + custom_data{fireball_item:1b}，由全局进度检测发射；5 秒冷却