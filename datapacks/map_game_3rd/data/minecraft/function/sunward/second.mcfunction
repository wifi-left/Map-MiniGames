##
## 阳光守卫战：每秒逻辑（由 map_main/second 在 sunward.state 1.. 时调用）
##
execute unless score sunward.state state matches 1..100 run return 0

# 状态 1：场地加载中
execute if score sunward.state state matches 1 run title @a[team=sunward] actionbar {text:"阳光守卫战：场地加载中……",color:"gray"}

# 仅准备/战斗阶段：持续保护与增益、快捷栏补齐、场地抛射物/掉落物清理
execute if score sunward.state state matches 2..3 run function minecraft:sunward/second_playing
execute if score sunward.state state matches 2..3 run scoreboard players enable @a[team=sunward,gamemode=adventure] sunward.trigger

# 状态 2：准备倒计时（15 秒，单位冻结）
execute if score sunward.state state matches 2 run scoreboard players remove sunward.time board 1
execute if score sunward.state state matches 2 if score sunward.time board matches ..0 run return run function minecraft:sunward/resetover

# 状态 3：战斗倒计时；时间到本轮结束
execute if score sunward.state state matches 3 run scoreboard players remove sunward.time board 1
execute if score sunward.state state matches 3 if score sunward.time board matches ..0 run return run function minecraft:sunward/round/end

# HUD
execute if score sunward.state state matches 2..3 run function minecraft:sunward/game/hud
