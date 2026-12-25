##
## 采蜜大作战：单个被采集节点判定（宏：id,kind,k,x,y,z,block,facing）
## 判定为被采集：记录等级为 5（或 step 置的待消费 -1）且方块实际已不是 honey_level=5
## 距离放宽到 6.5：原版交互按眼睛到方块中心算，玩家站远时脚到角落距离会超过 4.5
## 仅在尚未找到采集节点时触发（finder.harv.node = -1）
##
$execute if score finder.harv.node board matches ..-1 positioned $(x) $(y) $(z) if entity @s[distance=..6.5] if score n$(id).lvl finder.node matches 5 unless block $(x) $(y) $(z) minecraft:$(block)[honey_level=5] run function minecraft:finder/collect/nodes/harvest_found with storage finder:collect work
$execute if score finder.harv.node board matches ..-1 positioned $(x) $(y) $(z) if entity @s[distance=..6.5] if score n$(id).lvl finder.node matches -1 run function minecraft:finder/collect/nodes/harvest_found with storage finder:collect work
