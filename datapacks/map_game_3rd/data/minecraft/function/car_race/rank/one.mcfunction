##
## 赛车：计算单个参赛玩家当前名次并暂存在坐骑 data.rank（避免覆盖他人进度）
##
scoreboard players operation car.tmp.p temp = @s car.rank
scoreboard players operation car.tmp.r temp = car.finish.count board
scoreboard players add car.tmp.r temp 1
execute as @a[team=car.play,gamemode=adventure] if score @s car.rank > car.tmp.p temp run scoreboard players add car.tmp.r temp 1
execute on vehicle store result entity @s data.rank int 1 run scoreboard players get car.tmp.r temp
