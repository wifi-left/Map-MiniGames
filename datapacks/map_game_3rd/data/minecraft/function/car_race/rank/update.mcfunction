##
## 赛车：更新所有参赛玩家的实时名次（写入 car.rank）
## 进度 = 完成圈数 * 10 + 检查点进度；已完赛玩家名次 = 完赛顺序
##
execute as @a[team=car.play,gamemode=adventure] run function minecraft:car_race/rank/progress
execute as @a[team=car.play,gamemode=adventure] run function minecraft:car_race/rank/one
execute as @a[team=car.play,gamemode=adventure] run function minecraft:car_race/rank/apply
execute as @a[team=car.play,tag=car.finish] run scoreboard players operation @s car.rank = @s car.finish
