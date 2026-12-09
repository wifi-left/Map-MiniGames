##
## 躲猫猫：动物对节点的每秒探测
## 站在 2 格内即累计进度（不再要求静止）；飞行中不计入。
##
$execute if score hide.e$(id) board matches 1 if score hide.l$(id) board matches 0 positioned $(x) $(y) $(z) if entity @a[team=hide.play.ani,gamemode=adventure,distance=..2,tag=!hide.flying,limit=1] run function hideseek/node/gain {id:$(id),x:$(x),y:$(y),z:$(z)}
