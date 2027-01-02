##
## 工坊大师：结束当前波次，清理全部工坊并展示当前累计排名
##
execute unless score workshop.state state matches 3 run return 0
scoreboard players set workshop.state state 4

# 当前波次玩家归档、停用档案并转为旁观
execute as @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/wave/end_player

# 清空全部 16 间工坊的工作站/篝火/自用箱/掉落物并补满资源
function workshop/station/reset_all

# 重置展示/交付实体为等待状态
function workshop/display/spawn_all

# 过渡倒计时（默认 5 秒）
scoreboard players operation workshop.phase board = workshop.cfg.transition_ticks board

# 展示当前累计排名（前 5 名 + 每位玩家自己的名次/完成数/用时）
function workshop/rank/display_wave

# 从等待队列准备下一波（最多 16 人；队列为空则不准备）
function workshop/queue/prepare_batch
