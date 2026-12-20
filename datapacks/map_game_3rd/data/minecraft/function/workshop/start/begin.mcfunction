##
## 工坊大师：区块就绪后初始化第一波、等待队列、工坊与展示实体
##
# 清理上一场残留与全服玩家本模块状态（保留本场等待区玩家在队伍中）
function workshop/cleanup/all

# 每场新开局随机打乱本场共享订单顺序
function workshop/shuffle/run

# 工坊锚点、场地复位与展示/交付实体
function workshop/station/spawn_markers
function workshop/station/reset_all
function workshop/display/spawn_all

# 记录当前等待区的冒险模式玩家为本场参与者
tag @a[team=workshop,gamemode=adventure] add workshop.session
scoreboard players set workshop.pcount board 0
execute as @a[tag=workshop.session] run scoreboard players add workshop.pcount board 1

# 分配第一波（最多 16 人）
scoreboard players set workshop.assign.slot board 0
function workshop/wave/assign_initial

# 其余参与者进入等待队列并旁观
execute as @a[tag=workshop.session,tag=!workshop.wave,tag=!workshop.queued] run function workshop/queue/add

# 初始化第一波玩家（清物品、传送站位、刷新订单展示）
execute as @a[tag=workshop.wave] run function workshop/wave/prepare_player

# 初始化波次状态与准备倒计时
scoreboard players set workshop.wave board 0
scoreboard players set workshop.elapsed board 0
scoreboard players set workshop.time board 0
scoreboard players set workshop.state state 2
scoreboard players operation workshop.phase board = workshop.cfg.prep_ticks board

title @a[team=workshop] title {"text":"工坊大师","color":"gold","bold":true}
title @a[team=workshop] subtitle {"text":"准备中… 查看展示台当前订单与加工指引！","color":"yellow"}
tellraw @a[team=workshop] ["\n ",{"text":"工坊大师","bold":true,"color":"gold"},"§6：按共享订单序列逐单加工并到交付台提交，不能跳单！所有资源节点与补给箱自动补满。每波 §e",{"score":{"name":"workshop.limit","objective":"board"}},"§6 秒，共 §e",{"score":{"name":"workshop.pcount","objective":"board"}},"§6 人参与，前 16 人先上场、其余排队。\n"]
