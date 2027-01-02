# 清理上一场残留与当前队伍玩家本模块状态（保留本场等待区玩家在队伍中）
function blueprint/cleanup/all

# 记录当前等待区的冒险模式玩家为本场参与者（slot=-1/q=0 表示尚未分配）
scoreboard players set @a[team=blueprint,gamemode=adventure] blueprint.slot -1
scoreboard players set @a[team=blueprint,gamemode=adventure] blueprint.q 0
scoreboard players set blueprint.pcount board 0
execute as @a[team=blueprint,gamemode=adventure] run scoreboard players add blueprint.pcount board 1

# 分配第一波（最多 16 人）
scoreboard players set blueprint.assign.slot board 0
function blueprint/wave/assign_initial

# 其余参与者进入等待队列并旁观
execute as @a[team=blueprint,scores={blueprint.slot=-1,blueprint.q=0}] run function blueprint/queue/add

# 同时清空全部 16 个建造台的建筑区与参考区
function blueprint/station/clear_all

# 初始化第一波玩家：清物品、传送站位、先清空再加载随机样板
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] run function blueprint/wave/prepare_player

# 初始化波次状态与准备倒计时
scoreboard players set blueprint.wave board 0
scoreboard players set blueprint.elapsed board 0
scoreboard players set blueprint.time board 0
scoreboard players set blueprint.state state 2
scoreboard players operation blueprint.phase board = blueprint.cfg.prep_ticks board

title @a[team=blueprint] title {"text":"蓝图筑造","color":"gold","bold":true}
title @a[team=blueprint] subtitle {"text":"准备中… 看清参考区样板！","color":"yellow"}
tellraw @a[team=blueprint] ["\n ",{"text":"蓝图筑造","bold":true,"color":"gold"},"§6：照着参考区的 7×7×7 样板，在旁边的建造区逐格复刻！每完成一张立即自动换下一张，按完成数排名（同分比完成最后一张的波次内用时）。快捷栏混凝土自动补满，冒险模式 + 急迫 IV；每波 §e",{"score":{"name":"blueprint.limit","objective":"board"}},"§6 秒，共 §e",{"score":{"name":"blueprint.pcount","objective":"board"}},"§6 人参与，前 16 人先上场、其余排队。\n"]
execute as @a[team=blueprint,scores={blueprint.slot=0..15}] run title @s subtitle {"text":"5 秒后开始，先看清参考区样板！","color":"yellow"}
