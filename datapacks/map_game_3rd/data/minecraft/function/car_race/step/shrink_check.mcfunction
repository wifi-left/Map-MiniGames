##
## 赛车：收尾判定（实时统计未完成人数 = 仍在参赛且未完赛的冒险模式玩家）
## - 未完成人数为 0：全部完赛/离场，立即结算
## - 已完成 3 人，或只剩 1 人未完成：若剩余时间 >30 秒缩短为 30 秒
##
scoreboard players set car.unfinished board 0
execute as @a[team=car.play,gamemode=adventure,tag=!car.finish] run scoreboard players add car.unfinished board 1
execute if score car.unfinished board matches ..0 run return run function minecraft:car_race/over/over
execute if score car.finish.count board matches 3.. if score car.time board matches 31.. run function minecraft:car_race/step/shrink_time
execute if score car.unfinished board matches 1 if score car.time board matches 31.. run function minecraft:car_race/step/shrink_time
