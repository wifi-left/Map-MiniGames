##
## 打地鼠：每 tick 逻辑（由 map_main/main 在 whack.state 1.. 时调用）
##
execute unless score whack.state state matches 1..100 run return 0

# 准备/对局阶段无人参与：提前结算
execute if score whack.state state matches 2..3 unless entity @a[team=whack,scores={whack.cd=0..}] run return run function minecraft:whack/over/over

# 仅对局进行中（状态 3）执行玩法逻辑
execute unless score whack.state state matches 3 run return 0

# 炸弹冷却逐 tick 递减（20 刻 = 1 秒）
scoreboard players remove @a[team=whack,scores={whack.cd=1..}] whack.cd 1

# 先处理左键攻击命中（避免寿命归零同 tick 时误判为超时）
execute in minecraft:overworld as @e[type=interaction,tag=whack.target] at @s if data entity @s attack.player run function minecraft:whack/click/handle

# 目标存活倒计时（2 秒 = 40 刻），归零自动消失
function minecraft:whack/slot/tick

# 目标生成节奏
function minecraft:whack/spawn/tick
