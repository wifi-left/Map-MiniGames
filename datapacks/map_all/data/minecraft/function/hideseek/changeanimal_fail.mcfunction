##
## 躲猫猫：伪装失败（回收本次生成的伪装，保留原来的伪装）
## 以玩家为 @s 执行
##
kill @e[tag=neww]
tag @e remove shouldtp
tellraw @s ["\n§a   §l无法切换：方块不支持\n"]
advancement grant @s only games/hide_block_animal
return 0