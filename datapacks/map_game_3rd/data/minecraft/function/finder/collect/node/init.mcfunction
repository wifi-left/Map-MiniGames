##
## 采蜜大作战：节点初始化（宏：id,x,y,z,facing,block,level）
## 由 nodes/init_all 或 debug/set_node_honey 通过 with storage finder:collect work 调用
##
$setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=$(level)] replace
$scoreboard players set n$(id).lvl finder.node $(level)
$execute store result score n$(id).t finder.node run random value 1..5
