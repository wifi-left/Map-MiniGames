##
## 节奏回响：每 tick 逻辑（由 map_main/main 在 rhythm.state 1.. 时调用）
##
execute unless score rhythm.state state matches 1..6 run return 0

# 状态 1：等待强制加载区域区块就绪后再建立档案与开局（避免传送当 tick 区块未加载导致名字/档案失败）
execute if score rhythm.state state matches 1 unless loaded -452 -60 340 run return 0
execute if score rhythm.state state matches 1 unless loaded -448 -58 345 run return 0
execute if score rhythm.state state matches 1 unless loaded -456 -58 345 run return 0
execute if score rhythm.state state matches 1 run return run function minecraft:rhythm/resetover

# 仅监听当前是否有玩家存活：有存活才继续游戏，无存活立即结束整场
execute if score rhythm.state state matches 2..6 unless entity @a[team=rhythm,tag=rhythm.alive] run return run function minecraft:rhythm/over/over

# 状态 2..6：清理掉落物、识别丢弃音符并补发音符物品
execute if score rhythm.state state matches 2..6 run function minecraft:rhythm/input/process

# 各状态逻辑（当前状态处理完后 return，避免同一 tick 连续推进多个阶段）
# 状态 2：开局 5 秒准备倒计时
execute if score rhythm.state state matches 2 run return run function minecraft:rhythm/round/prepare_tick
# 状态 3：播放回响序列
execute if score rhythm.state state matches 3 run return run function minecraft:rhythm/seq/tick
# 状态 4：播放后准备
execute if score rhythm.state state matches 4 run return run function minecraft:rhythm/round/prep_tick
# 状态 5：复现输入与判定
execute if score rhythm.state state matches 5 run return run function minecraft:rhythm/round/input_tick
# 状态 6：本轮结束展示
execute if score rhythm.state state matches 6 run return run function minecraft:rhythm/round/result_tick
