##
## 躲猫猫：随机抽一个节点位，未选过就启用，直到抽满
##
execute store result score hide.rnd board run random value 1..6
execute store result storage hideseek:tmp n int 1 run scoreboard players get hide.rnd board
function hideseek/node/pick with storage hideseek:tmp
execute if score hide.chosen board < hide.enabledcnt board run function hideseek/node/select_loop
