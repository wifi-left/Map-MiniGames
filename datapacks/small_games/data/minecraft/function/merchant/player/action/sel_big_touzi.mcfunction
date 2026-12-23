clear @s
tellraw @s ["§6你选择了§b§l摇大骰子§6。"]
scoreboard players set merchant.touzi.type board 3
execute store result score merchant.jump.step board run random value 1..12
scoreboard players set merchant.roll.show board 0
scoreboard players set merchant.state state 3
execute at @s run function minecraft:merchant/animation/dice_start
