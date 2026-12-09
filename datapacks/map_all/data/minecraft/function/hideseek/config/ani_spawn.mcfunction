##
## 躲猫猫：从本图出生点池随机取一个位置（允许重复出生），以玩家为 @s 执行
##
execute store result score hide.rnd board run random value 0..4096
scoreboard players operation hide.rnd board %= hide.spawncnt board
execute store result storage hideseek:tmp i int 1 run scoreboard players get hide.rnd board
function hideseek/lib/copy_spawn with storage hideseek:tmp
function utils:tp with storage hideseek:tmp pos
