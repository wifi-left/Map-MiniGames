##
## 工坊大师：区块就绪后初始化第一波、等待队列、工坊与展示实体
##
# 清理上一场残留与当前队伍玩家本模块状态（保留本场等待区玩家在队伍中）
function workshop/cleanup/all

# 每场新开局随机打乱本场共享订单顺序
function workshop/shuffle/run

# 工坊锚点、场地复位与展示/交付实体
function workshop/station/spawn_markers
function workshop/station/reset_all
function workshop/display/spawn_all

# 记录当前等待区的冒险模式玩家为本场参与者（slot=-1/q=0 表示尚未分配）
scoreboard players set @a[team=workshop,gamemode=adventure] workshop.slot -1
scoreboard players set @a[team=workshop,gamemode=adventure] workshop.q 0
scoreboard players set workshop.pcount board 0
execute as @a[team=workshop,gamemode=adventure] run scoreboard players add workshop.pcount board 1

# 计算本场实际每队人数上限 team.cap（1=不组队；2/3/4=设定上限；auto(0)=ceil(人数/16)）
scoreboard players set workshop.team.cap board 1
execute if score workshop.cfg.team_size board matches 2..4 run scoreboard players operation workshop.team.cap board = workshop.cfg.team_size board
execute if score workshop.cfg.team_size board matches 0 run function workshop/group/calc_auto_cap

# 不组队（team.cap=1）：走原有个人分配与队列；组队（team.cap>1）：按队装箱并整队分配波次
scoreboard players set workshop.assign.slot board 0
execute if score workshop.team.cap board matches 1 run function workshop/wave/assign_initial
execute if score workshop.team.cap board matches 1 as @a[team=workshop,scores={workshop.slot=-1,workshop.q=0}] run function workshop/queue/add
execute if score workshop.team.cap board matches 2.. run function workshop/group/form_all

# 初始化第一波玩家（清物品、传送站位、刷新订单展示）
execute as @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/wave/prepare_player

# 初始化波次状态与准备倒计时
scoreboard players set workshop.wave board 0
scoreboard players set workshop.elapsed board 0
scoreboard players set workshop.time board 0
scoreboard players set workshop.state state 2
scoreboard players operation workshop.phase board = workshop.cfg.prep_ticks board

title @a[team=workshop] title {"text":"工坊大师","color":"gold","bold":true}
execute if score workshop.cfg.bingo board matches 0 run title @a[team=workshop] subtitle {"text":"准备中… 查看展示台当前订单与加工指引！","color":"yellow"}
execute if score workshop.cfg.bingo board matches 1 run title @a[team=workshop] subtitle {"text":"Bingo：5×5 自由交付！右键展示台查看 5×5 表","color":"yellow"}
execute if score workshop.cfg.bingo board matches 0 run tellraw @a[team=workshop] ["\n ",{"text":"工坊大师","bold":true,"color":"gold"},"§6：按共享订单序列逐单加工并到交付台提交，不能跳单！所有资源节点与补给箱自动补满。每波 §e",{"score":{"name":"workshop.limit","objective":"board"}},"§6 秒，共 §e",{"score":{"name":"workshop.pcount","objective":"board"}},"§6 人参与，前 16 人先上场、其余排队。\n"]
execute if score workshop.cfg.bingo board matches 1 run tellraw @a[team=workshop] ["\n ",{"text":"工坊大师 · Bingo","bold":true,"color":"gold"},"§6：5×5 共 25 格自由顺序交付，同一波内全部队伍共享同一张表（本场表固定）。率先连成一线记录连线用时，本波继续跑满；全场按§e连线用时§6、未完成者按§e点亮格数§6统一排名。右键展示台图标查看 5×5 表！\n"]
execute if score workshop.team.cap board matches 2.. run tellraw @a[team=workshop] ["§e[组队模式] §f每队上限 §a",{"score":{"name":"workshop.team.cap","objective":"board"}}," §f人，同队共用一间工坊并共享进度，共组成 §a",{"score":{"name":"workshop.group.k","objective":"board"}}," §f支队伍。\n"]
