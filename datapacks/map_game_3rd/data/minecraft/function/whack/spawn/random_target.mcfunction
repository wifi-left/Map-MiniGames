##
## 打地鼠：随机目标类型（普通 75%、金色 10%、炸弹 15%）
## 1..75 普通（type=1）；76..85 金色（type=2）；86..100 炸弹（type=3）
##
execute store result score whack.tmp.roll temp run random value 1..100
scoreboard players set whack.tmp.type board 1
execute if score whack.tmp.roll temp matches 76..85 run scoreboard players set whack.tmp.type board 2
execute if score whack.tmp.roll temp matches 86..100 run scoreboard players set whack.tmp.type board 3
function minecraft:whack/spawn/target
