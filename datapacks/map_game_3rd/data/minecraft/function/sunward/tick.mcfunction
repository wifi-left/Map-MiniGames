##
## 阳光守卫战：每 tick 逻辑（由 map_main/main 在 sunward.state 1.. 时调用）
##
execute unless score sunward.state state matches 1.. run return 0

# 离场/掉线玩家自动移出 BossBar 可见列表（/trigger hub 已由 cleartags 清标签；掉线玩家下一 tick 起不在 @a）
execute if score sunward.state state matches 2..3 run bossbar set minecraft:sunward players @a[team=sunward,gamemode=adventure]

# 准备/战斗阶段：处理塔位与召唤区右键、装置对话触发（单位冻结时也可操作布置/召唤）
execute if score sunward.state state matches 2..3 in minecraft:overworld run function minecraft:sunward/interact/tick

# 仅剩一队或全员离场时提前结束整场（保留常规结算与派对流程）
execute if score sunward.state state matches 2..3 run function minecraft:sunward/game/check_teams
# 失败提示过渡阶段全员离场：直接整场结算（清理后续 after_end 调度）
execute if score sunward.state state matches 4 unless entity @a[team=sunward] run return run function minecraft:sunward/over/over

# 仅战斗阶段运行单位逻辑
execute unless score sunward.state state matches 3 run return 0

# 无参与者则直接整场结束
execute unless entity @a[team=sunward,gamemode=adventure] run return run function minecraft:sunward/over/over

# 核心血量归零 → 本轮结束
execute if score sunward.core.hp state matches ..0 run return run function minecraft:sunward/round/end

# 装置与僵尸行动
execute in minecraft:overworld run function minecraft:sunward/tower/tick
execute in minecraft:overworld as @e[tag=sunward.zombie] at @s run function minecraft:sunward/zombie/tick
