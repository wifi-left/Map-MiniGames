##
## 躲猫猫：尝试启用第 $(n) 个节点位（已启用则忽略）
##
scoreboard players set hide.pick.new board 0
$execute if score hide.e$(n) board matches 0 run scoreboard players set hide.pick.new board 1
$execute if score hide.pick.new board matches 1 run scoreboard players set hide.e$(n) board 1
execute if score hide.pick.new board matches 1 run scoreboard players add hide.chosen board 1
