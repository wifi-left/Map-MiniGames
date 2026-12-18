##
## 节奏回响：状态 5 复现阶段倒计时、通关判定、本轮结束与超时判定
##
scoreboard players remove rhythm.phase board 1

# 达到最大序列长度：有存活玩家完成则通关并立即结算
execute if score rhythm.len board >= rhythm.cfg.max_len board run function minecraft:rhythm/round/check_finish
execute if score rhythm.state state matches 100 run return 0

# 所有存活玩家均已完成或已无存活玩家：本轮结束进入状态 6
scoreboard players set rhythm.unfinished board 0
execute as @a[team=rhythm,tag=rhythm.alive] if score @s rhythm.progress < rhythm.len board run scoreboard players add rhythm.unfinished board 1
execute if score rhythm.unfinished board matches 0 run return run function minecraft:rhythm/round/end

# 复现限时耗尽：淘汰所有存活玩家并结束本轮
execute if score rhythm.phase board matches ..0 run function minecraft:rhythm/round/timeout
