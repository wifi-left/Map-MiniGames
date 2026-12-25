##
## 采蜜大作战：采集事件处理（执行者为采集的玩家）
## 定位被采集节点、重置记录与计时；危险蜂巢的激怒由 nodes/harvest_found 在蜂巢位置触发
##
scoreboard players set finder.harv.node board -1
scoreboard players set finder.harv.kind board 0
scoreboard players set finder.harv.ok board 0
scoreboard players set finder.n.harv.idx board 0
execute store result storage finder:collect scan.idx int 1 run scoreboard players get finder.n.harv.idx board
function minecraft:finder/collect/nodes/harvest_loop with storage finder:collect scan
scoreboard players set finder.harv.ok board 0
execute if score finder.harv.node board matches 0.. run scoreboard players set finder.harv.ok board 1
execute if score finder.harv.ok board matches 0 run return 0

tellraw @s ["§a采集成功！记得把蜂蜜带回交付点！"]
execute at @s run playsound minecraft:entity.bee.pollinate player @s ~ ~ ~ 1 1 1
