##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
execute run summon minecraft:block_display 453 -1 -473 {Invulnerable:1b,Tags:["hide.animals","neww","hide.wtf"],block_state:"minecraft:oak_leaves"}
# 先移动到目标点，再对齐方块位置，最后按脚下方块伪装
execute as @e[tag=neww] run function minecraft:hideseek/during/ran_block_tp
execute as @e[tag=neww] at @s align xyz run tp @s ~ ~ ~
execute as @e[tag=neww] run function minecraft:hideseek/during/fake_mimic
tag @e[tag=neww] remove neww

