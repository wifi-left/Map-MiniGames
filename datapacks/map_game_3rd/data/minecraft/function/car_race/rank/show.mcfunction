##
## 赛车：结算完整排名展示（宏循环；按名次数逐一输出玩家）
## 用法：由 over/over 通过 storage minecraft:car_race rank{r:1} 调用
##
$execute if entity @a[team=car.play,scores={car.rank=$(r)}] run tellraw @a [{"text":"  第 $(r) 名：","color":"gold"},{"selector":"@a[team=car.play,scores={car.rank=$(r)}]","color":"aqua"}]
scoreboard players add car.rank.idx board 1
execute store result storage minecraft:car_race rank.r int 1 run scoreboard players get car.rank.idx board
execute if score car.rank.idx board <= car.rank.total board run function minecraft:car_race/rank/show with storage minecraft:car_race rank
