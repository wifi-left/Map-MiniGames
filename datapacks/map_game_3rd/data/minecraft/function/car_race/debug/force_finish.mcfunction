##
## 赛车：调试强制玩家完赛（记录完赛顺序并发放结算）
## 用法：/execute as <玩家> run function car_race/debug/force_finish
##
execute unless entity @s[team=car.play,gamemode=adventure] run return run tellraw @s ["§c[赛车调试] 执行者必须是正在参赛的冒险模式玩家。"]
execute if entity @s[tag=car.finish] run return run tellraw @s ["§c[赛车调试] 该玩家已完赛。"]
scoreboard players operation @s number = car.laps.limit board
scoreboard players remove @s number 1
scoreboard players set @s car.cp 2
function minecraft:car_race/lap/complete
tellraw @s ["§a[赛车调试] 已强制完赛。"]
