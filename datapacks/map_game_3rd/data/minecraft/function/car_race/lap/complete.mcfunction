##
## 赛车：完成一圈（由 enter_finish 在检查点进度=2 时调用）
##
scoreboard players set @s car.cp 0
scoreboard players add @s number 1
# 新的一圈：重置本圈道具带拾取记录（每条道具带每圈只能领取一次）
tag @s remove car.band.1
tag @s remove car.band.2
tag @s remove car.band.3
tag @s remove car.band.4
tag @s remove car.band.5
execute if score @s number < car.laps.limit board run return run function minecraft:car_race/lap/lap_done

# ===== 完成全部圈数：按持久完赛计数（car.finish.count）记录名次并发派对积分（5/4/3/2/1） =====
execute if entity @s[tag=car.finish] run return 0
# 当前计数 = 已完赛人数，决定本次完赛的派对积分档位（仅 play.total 生效）
execute if score car.finish.count board matches 0 run function minecraft:small_games/total/win_score {score:5}
execute if score car.finish.count board matches 1 run function minecraft:small_games/total/win_score {score:4}
execute if score car.finish.count board matches 2 run function minecraft:small_games/total/win_score {score:3}
execute if score car.finish.count board matches 3 run function minecraft:small_games/total/win_score {score:2}
execute if score car.finish.count board matches 4.. run function minecraft:small_games/total/win_score {score:1}

# 完赛计数 +1；该玩家名次 = 计数新值（掉线也不回退、不补位）
scoreboard players add car.finish.count board 1
scoreboard players operation @s car.finish = car.finish.count board
scoreboard players operation @s car.rank = @s car.finish
tag @s add car.finish
title @s title {"text":"完赛！","color":"gold","bold":true}
title @s subtitle [{"text":"第 ","color":"yellow"},{"score":{"name":"@s","objective":"car.finish"},"color":"aqua"},{"text":" 名","color":"yellow"}]
tellraw @a[team=car.play] [{"selector":"@s","color":"aqua"},{"text":" 第 ","color":"green"},{"score":{"name":"@s","objective":"car.finish"},"color":"yellow"},{"text":" 名完赛！","color":"green"}]
execute as @a[team=car.play] at @s run playsound entity.player.levelup player @s ~ ~ ~ 1 1.6 1

# 完赛：清理赛车、物品与状态，转旁观继续观战
execute on vehicle if entity @s[tag=car.vehicle] run kill @s
ride @s dismount
gamemode spectator @s
execute in parkourworld run tp @s 642.0 -58 -108.0 -180 0
clear @s
item replace entity @s hotbar.8 with air
scoreboard players set @s car.speed 0
scoreboard players set @s car.boost 0
scoreboard players set @s car.shield 0
scoreboard players set @s car.slow 0
tag @s remove car.slow.50
tag @s remove car.slow.40
tag @s remove car.riding

# 完赛收尾检查（此时本人已转旁观，未完成人数统计准确；为 0 则立即结算）
function minecraft:car_race/step/shrink_check
