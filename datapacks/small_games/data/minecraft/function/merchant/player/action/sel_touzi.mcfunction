clear @s
tellraw @s ["§6你选择了§b§l摇普通骰子§6。"]
scoreboard players set merchant.touzi.type board 1
# 先确定最终步数并隐藏，保证动画显示与最终步数一致
execute store result score merchant.jump.step board run random value 1..6
scoreboard players set merchant.roll.show board 0
scoreboard players set merchant.state state 3
execute at @s run function minecraft:merchant/animation/dice_start
