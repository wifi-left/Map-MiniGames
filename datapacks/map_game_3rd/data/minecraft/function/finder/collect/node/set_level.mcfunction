##
## 采蜜大作战：设置单个节点蜂蜜等级（宏：id,x,y,z,facing,block,level）
##
$scoreboard players set n$(id).lvl finder.node $(level)
$execute if score n$(id).lvl finder.node matches 5 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=5] replace
$execute if score n$(id).lvl finder.node matches 4 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=4] replace
$execute if score n$(id).lvl finder.node matches 3 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=3] replace
$execute if score n$(id).lvl finder.node matches 2 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=2] replace
$execute if score n$(id).lvl finder.node matches 1 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=1] replace
$execute if score n$(id).lvl finder.node matches 0 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=0] replace
$execute store result score n$(id).t finder.node run random value 1..5
