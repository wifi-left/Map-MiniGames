##
## 采蜜大作战：确认采集节点并重置记录（宏：id,kind,k,x,y,z,block,facing）
## 执行位置 = 被采节点方块；执行者 = 采集者
## 危险蜂巢（k:2）采集时在蜂巢下方一格生成 1~3 只激怒蜜蜂
##
$scoreboard players set finder.harv.node board $(id)
$scoreboard players set finder.harv.kind board $(k)
$scoreboard players set n$(id).lvl finder.node 0
$setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=0] replace
$execute store result score n$(id).t finder.node run random value 1..5
execute if score finder.harv.kind board matches 2 run function minecraft:finder/collect/anger
