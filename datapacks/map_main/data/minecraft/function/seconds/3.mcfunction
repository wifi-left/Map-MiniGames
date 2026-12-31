##
## Datapack Upgrader v1.0.2 by wifi_left
## If you encounter a problem, make an issue on https://github.com/wifi-left/Datapack-Upgrader
## 
# say 3
# execute if score zombie.state state matches 1 run function zombieever/o_f_tick
execute if score zombie.state state matches 1.. run function zombieever/o_f_tick

execute if entity @a[team=bw.bridge] run function bridge_practice/second


execute if score hunger.state state matches 1.. in airworld run function hunger/second
execute if score hunger.state state matches 0 in airworld run effect give @a[team=hunger] resistance 2 25 true
effect give @a[team=golf] resistance 2 25 true

bossbar set minecraft:hungergame players @a[team=hunger]
function o_f_tick

execute if score live.state state matches 1.. run function minecraft:live/second
execute if entity @a[team=wait.total] run function minecraft:small_games/total/start_second
# execute unless entity @a[team=wait.total] if entity @a[tag=play.total] run function minecraft:small_games/total/start_second
execute if score gametotal state matches 1.. run function minecraft:small_games/total/second
execute if score desk.state state matches 1.. run function minecraft:desk/second

execute if score sw.state state matches 1.. run function minecraft:cloud/second

execute if score duel.state state matches 1.. run function minecraft:duel/hftick
execute if score car.state state matches 1.. in parkourworld run function minecraft:car_race/second
execute if score endwolf.state state matches 1.. run function endless_wolf/second


effect give @a[team=blaze.wait] resistance 2 25 true
execute if score blaze.state state matches 1.. in killerworld run function minecraft:blaze/second


execute if score sheepwars.state state matches 1.. in airworld run function minecraft:sheepwars/second
execute if score disaster.snow.state state matches 1.. in airworld run function minecraft:disaster/snow/second
execute if score disaster.snow.state state matches 1.. in airworld run function minecraft:disaster/snow/1_4_tick
execute if score firstoutwins.state state matches 1.. in airworld run function minecraft:firstoutwins/second
execute if score pigfight.state state matches 1.. in overworld run function minecraft:pigfight/second


# 盲盒拍卖会：每秒逻辑（含等待区安全效果）
execute in overworld run function minecraft:auction/second
# 商贾传奇：每秒逻辑（棋盘在 lobby，仅活跃时执行）
execute in lobby if score merchant.state state matches 1..99 run function minecraft:merchant/second
# 节奏回响：每秒逻辑（准备倒计时 HUD / 旁观提示 / 安全保护）
execute if score rhythm.state state matches 1.. in overworld run function minecraft:rhythm/second
# 方块扫雷：每秒逻辑（准备/过渡/回合倒计时 HUD 与安全保护）
execute if score sweeper.state state matches 1.. in overworld run function minecraft:sweeper/second
# 方块问答王：每秒逻辑（准备/答题/结算 HUD 与安全保护）
execute if score quizzer.state state matches 1.. in overworld run function minecraft:quizzer/second
# 蓝图筑造：每秒逻辑（准备/过渡/波次倒计时 HUD、急迫 IV 与安全保护）
execute if score blueprint.state state matches 1.. in overworld run function minecraft:blueprint/second

# 节日游戏：每秒逻辑（准备/对局倒计时、HUD、红包雨节奏加速、抗性保护与结算）
execute if score festival.state state matches 1.. in overworld run function minecraft:festival/second
