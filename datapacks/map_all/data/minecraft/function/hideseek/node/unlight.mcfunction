$execute if score hide.l$(id) board matches 1 if score hide.dm$(id) board matches 0 run function hideseek/node/dismantle_award {x:$(x),y:$(y),z:$(z)}
$execute if score hide.l$(id) board matches 1 run scoreboard players remove hide.litcnt board 1
$execute if score hide.l$(id) board matches 1 run scoreboard players set hide.dm$(id) board 1
$execute if score hide.l$(id) board matches 1 positioned $(x) $(y) $(z) as @a[team=hide.play.hun,gamemode=adventure,distance=..2] run title @s title {"text":"拆除成功！","color":"red","bold":true}
$execute if score hide.l$(id) board matches 1 positioned $(x) $(y) $(z) as @a[team=hide.play.hun,gamemode=adventure,distance=..2] run title @s actionbar [{"text":"节点已拆除","color":"red"}]
$scoreboard players set hide.l$(id) board 0
$scoreboard players set hide.n$(id) board 0
$scoreboard players set hide.h$(id) board 0
$setblock $(x) $(y) $(z) soul_campfire[lit=false] replace
