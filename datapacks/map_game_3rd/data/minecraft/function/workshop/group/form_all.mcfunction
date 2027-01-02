##
## 工坊大师：组队模式开局分队装箱（team.cap > 1）
## 队数 K = ceil(N / team.cap)；各队容量在 base=floor(N/K) 与 base+1 间分配（相差不超过 1，且 ≤ team.cap）
## 装箱用大厅 party_pick：同一大厅组队整队放得下时优先整队进，剩余空位再随机补人；超容大厅队拆散随机分
## 前 16 支队直接占 slot 0..15 上场，其余队整队编入等待队列（队伍内部 q 相同，queue/pop 整队出队）
##
# 1. 计算 K、base、rem
scoreboard players operation workshop.group.k board = workshop.pcount board
scoreboard players operation workshop.group.k board += workshop.team.cap board
scoreboard players remove workshop.group.k board 1
scoreboard players operation workshop.group.k board /= workshop.team.cap board
execute unless score workshop.group.k board matches 1.. run scoreboard players set workshop.group.k board 1

scoreboard players operation workshop.group.base board = workshop.pcount board
scoreboard players operation workshop.group.base board /= workshop.group.k board
scoreboard players operation workshop.group.rem board = workshop.pcount board
scoreboard players operation workshop.group.rem board %= workshop.group.k board

# 2. 逐组装箱：每个玩家的 workshop.q 暂存组号 0..K-1
tag @a remove workshop.gpool
tag @a remove workshop.gcur
tag @a[team=workshop,gamemode=adventure] add workshop.gpool
scoreboard players set workshop.group.g board 0
function workshop/group/form_loop
tag @a remove workshop.gpool
tag @a remove workshop.gcur

# 3. 分配槽位（前 16 队）与后续整队队列（第 17 队起）
scoreboard players set workshop.group.s board 0
function workshop/group/assign_groups

# 队列指针：队列里的组 q = 组号 + 1（第 17 组号 16 对应 q=17），qtail = K（K<=16 时 qtail<K 对应空队列）
scoreboard players set workshop.qhead board 17
scoreboard players set workshop.qtail board 16
execute if score workshop.group.k board matches 17.. run scoreboard players operation workshop.qtail board = workshop.group.k board
