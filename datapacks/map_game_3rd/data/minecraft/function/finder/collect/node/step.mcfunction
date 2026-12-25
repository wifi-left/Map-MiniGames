##
## 采蜜大作战：模拟蜜蜂采蜜（宏：id,x,y,z,facing,block）
## 每秒调用一次：倒计时 1~5 秒，到点蜂蜜等级 +1（最高 5），并重置下一次补充计时
## 若记录等级为 5 但方块已被采集（实际等级不是 5），置 -1 待采集事件消费；超时未消费则归零重新补充
##
$scoreboard players remove n$(id).t finder.node 1
$execute if score n$(id).lvl finder.node matches 5 unless block $(x) $(y) $(z) minecraft:$(block)[honey_level=5] run execute store result score n$(id).t finder.node run random value 1..5
$execute if score n$(id).lvl finder.node matches 5 unless block $(x) $(y) $(z) minecraft:$(block)[honey_level=5] run scoreboard players set n$(id).lvl finder.node -1
$execute if score n$(id).t finder.node matches ..0 if score n$(id).lvl finder.node matches -1 run scoreboard players set n$(id).lvl finder.node 0
$execute if score n$(id).t finder.node matches ..0 if score n$(id).lvl finder.node matches 0..4 run scoreboard players add n$(id).lvl finder.node 1
$execute if score n$(id).t finder.node matches ..0 if score n$(id).lvl finder.node matches 1 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=1] replace
$execute if score n$(id).t finder.node matches ..0 if score n$(id).lvl finder.node matches 2 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=2] replace
$execute if score n$(id).t finder.node matches ..0 if score n$(id).lvl finder.node matches 3 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=3] replace
$execute if score n$(id).t finder.node matches ..0 if score n$(id).lvl finder.node matches 4 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=4] replace
$execute if score n$(id).t finder.node matches ..0 if score n$(id).lvl finder.node matches 5 run setblock $(x) $(y) $(z) minecraft:$(block)[facing=$(facing),honey_level=5] replace
$execute if score n$(id).t finder.node matches ..0 run execute store result score n$(id).t finder.node run random value 1..5
