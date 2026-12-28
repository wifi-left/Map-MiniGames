##
## 赛车：统计仍在参赛人数（调试/兜底）；收尾判定与提前结算统一交给 shrink_check
##
scoreboard players set car.active board 0
execute as @a[team=car.play,gamemode=adventure] run scoreboard players add car.active board 1
function minecraft:car_race/step/shrink_check
