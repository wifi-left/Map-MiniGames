##
## 采蜜大作战：节点恢复空巢（宏：id,x,y,z,facing,block）
##
$setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=0] replace
$scoreboard players set n$(id).lvl finder.node 0
$execute store result score n$(id).t finder.node run random value 1..5
