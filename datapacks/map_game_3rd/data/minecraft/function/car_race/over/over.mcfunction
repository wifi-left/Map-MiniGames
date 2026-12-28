##
## 赛车：整场结算（清理场地、计算完整排名并发放派对积分、展示后 5 秒回大厅/派对下一局）
##
execute if score car.state state matches 100 run return 0
scoreboard players set car.state state 100
schedule clear minecraft:car_race/try_reset
schedule clear minecraft:car_race/over/tp

# 清理赛车/道具/陷阱/追踪弹/掉落物并恢复起点终点围墙
function minecraft:car_race/cleanup/world

# 玩家转旁观并回到旁观位
gamemode spectator @a[team=car.play]
execute in parkourworld run tp @a[team=car.play] 642.0 -58 -108.0 -180 0
clear @a[team=car.play]
item replace entity @a[team=car.play] hotbar.8 with air
scoreboard players set @a[team=car.play] car.speed 0
scoreboard players set @a[team=car.play] car.boost 0
scoreboard players set @a[team=car.play] car.shield 0
scoreboard players set @a[team=car.play] car.slow 0
tag @a[team=car.play] remove car.slow.50
tag @a[team=car.play] remove car.slow.40
tag @a[team=car.play] remove car.riding

# ===== 计算完整排名 =====
# 已完赛玩家：名次 = 完赛顺序
execute as @a[team=car.play,tag=car.finish] run scoreboard players operation @s car.rank = @s car.finish
# 未完赛玩家：先写入进度 = 圈数*10 + 检查点
execute as @a[team=car.play,tag=!car.finish] run function minecraft:car_race/rank/progress
# 未完赛玩家起点名次 = 已完赛人数 + 1，并列同进度同名次
scoreboard players operation car.tmp.next board = car.finish.count board
scoreboard players add car.tmp.next board 1
tag @a[team=car.play] remove car.ranked
tag @a[team=car.play] remove car.rank.pick
function minecraft:car_race/rank/assign_all

# 未完赛玩家按最终名次前 5 名补发派对积分（已完赛玩家已在完赛时发分）
execute as @a[team=car.play,tag=!car.finish,scores={car.rank=1}] run function minecraft:small_games/total/win_score {score:5}
execute as @a[team=car.play,tag=!car.finish,scores={car.rank=2}] run function minecraft:small_games/total/win_score {score:4}
execute as @a[team=car.play,tag=!car.finish,scores={car.rank=3}] run function minecraft:small_games/total/win_score {score:3}
execute as @a[team=car.play,tag=!car.finish,scores={car.rank=4}] run function minecraft:small_games/total/win_score {score:2}
execute as @a[team=car.play,tag=!car.finish,scores={car.rank=5}] run function minecraft:small_games/total/win_score {score:1}

# 展示完整排名
scoreboard players set car.rank.total board 0
execute as @a[team=car.play] run scoreboard players add car.rank.total board 1
tellraw @a ["§a[I] ",{"bold":true,"color":"aqua","text":"赛车"}," §a: §b游戏结束！最终排名："]
scoreboard players set car.rank.idx board 1
data modify storage minecraft:car_race rank.r set value 1
execute if score car.rank.total board matches 1.. run function minecraft:car_race/rank/show with storage minecraft:car_race rank

# 名次与标题提示
execute as @a[team=car.play,scores={car.rank=1}] run title @s title {"text":"你赢了！","color":"gold","bold":true}
execute as @a[team=car.play,scores={car.rank=1}] run title @s subtitle [{"text":"你获得了第 1 名","color":"yellow"}]
execute as @a[team=car.play,scores={car.rank=2..}] run title @s title {"text":"游戏结束!","color":"gold","bold":true}
execute as @a[team=car.play,scores={car.rank=2..}] run title @s subtitle [{"text":"你的最终名次：第 ","color":"aqua"},{"score":{"name":"@s","objective":"car.rank"},"color":"yellow"},{"text":" 名","color":"aqua"}]
tellraw @a[team=car.play] ["§e你将在 §c5s §e后返回等候大厅。"]
schedule function minecraft:car_race/over/tp 5s replace
