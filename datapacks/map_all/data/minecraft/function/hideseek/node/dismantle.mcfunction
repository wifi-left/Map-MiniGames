##
## 躲猫猫：猎人拆除节点（只有已点亮的节点才能被拆）
##
$execute if score hide.l$(id) board matches 1 run scoreboard players set hide.q$(id) board 1
$execute if score hide.l$(id) board matches 1 run scoreboard players add hide.h$(id) board 1
$execute if score hide.l$(id) board matches 1 if score hide.h$(id) board matches 2.. run function hideseek/node/unlight {id:$(id),x:$(x),y:$(y),z:$(z)}
