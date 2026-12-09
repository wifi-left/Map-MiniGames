##
## 躲猫猫：在指定点（本图安全点，区块已加载）生成一个假方块，再按地图分布到 play_rect
##
$execute positioned $(x) $(y) $(z) run summon minecraft:block_display ~ ~ ~ {Invulnerable:1b,Tags:["hide.animals","neww","hide.wtf"],block_state:"minecraft:oak_leaves"}
execute as @e[tag=neww] run function minecraft:hideseek/during/ran_block_tp
execute as @e[tag=neww] at @s align xyz run tp @s ~ ~ ~
execute as @e[tag=neww] run function minecraft:hideseek/during/fake_mimic
tag @e[tag=neww] remove neww
