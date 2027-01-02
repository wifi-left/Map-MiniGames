##
## 蓝图筑造：结束当前波次，清理全部建造台并展示当前累计排名
##
execute unless score blueprint.state state matches 3 run return 0
scoreboard players set blueprint.state state 4

# 当前波次玩家归档、停用档案并转为旁观
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/wave/end_player

# 同时清空全部 16 个建造台的建筑区与参考区
function blueprint/station/clear_all
function blueprint/item/kill_drops

# 过渡倒计时（默认 5 秒）
scoreboard players operation blueprint.phase board = blueprint.cfg.transition_ticks board

# 展示当前累计排名（前 5 名 + 每位玩家自己的名次/完成数/用时）
function blueprint/rank/display_wave

# 从等待队列准备下一波（最多 16 人；队列为空则不准备）
function blueprint/queue/prepare_batch
