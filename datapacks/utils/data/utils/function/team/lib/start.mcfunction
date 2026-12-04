##
## 通用分队 API 的公共入口（由 utils:team/distribute* 调用，一般不用直接调）
## 宏：$(players) 玩家选择器、$(list) 队伍列表、$(after) 分配后命令、$(mode) 0=列表是队伍名 1=列表是命令
##
## 可选（带 seed/total 的调用才会出现）：
##   team.seed."<下标>"  该队伍在开始分配前已经有几个人（例如玩家手动选队后已入队）
##   team.total           全部参与人数（含已入队的人）；不写时按候选池人数算
##
## 分配思路：
##   1. 把选择器匹配到的玩家收进候选池（内部标签 utils.team.pool）
##   2. 每队人数上限 cap = 向上取整(总人数 / 队伍数)，按“开始分配前”的人数算一次（中途不重算）
##   3. 反复取“当前人数最少的一队”（初始人数来自 seed），让组队优先选出一批人分进去，直到池子分完
##

# 队伍列表不能为空（队伍数量 = 列表长度）
scoreboard players set tmp.utils.n board 0
execute store result score tmp.utils.n board run data get storage minecraft:utils_tmp team.list
execute unless score tmp.utils.n board matches 1.. run return run tellraw @s [{"text":"[分队API] 队伍列表为空，无法分队。","color":"red"}]

# 候选池
tag @a remove utils.team.pool
$tag $(players) add utils.team.pool
scoreboard players set tmp.utils.pool board 0
execute as @a[tag=utils.team.pool] run scoreboard players add tmp.utils.pool board 1
execute unless score tmp.utils.pool board matches 1.. run return run tellraw @s [{"text":"[分队API] 选择器没有匹配到任何玩家。","color":"red"}]

# 总人数：默认候选池；调用方可以用 team.total 传入“含已手动入队的人”的总数
scoreboard players operation tmp.utils.total board = tmp.utils.pool board
execute if data storage minecraft:utils_tmp team.total store result score tmp.utils.total board run data get storage minecraft:utils_tmp team.total
execute if score tmp.utils.total board < tmp.utils.pool board run scoreboard players operation tmp.utils.total board = tmp.utils.pool board

# 每队人数上限（向上取整）
scoreboard players operation tmp.utils.cap board = tmp.utils.total board
scoreboard players operation tmp.utils.cap board /= tmp.utils.n board
scoreboard players operation tmp.utils.rem board = tmp.utils.total board
scoreboard players operation tmp.utils.rem board %= tmp.utils.n board
execute if score tmp.utils.rem board matches 1.. run scoreboard players add tmp.utils.cap board 1

# 本次分配的人数记录：team.counts."<队伍下标>"，键不存在视为 0
# 有 seed 时从 seed 开始（已入队的人也算进最少人数判断）；没有就清空
execute if data storage minecraft:utils_tmp team.seed run data modify storage minecraft:utils_tmp team.counts set from storage minecraft:utils_tmp team.seed
execute unless data storage minecraft:utils_tmp team.seed run data modify storage minecraft:utils_tmp team.counts set value {}

# 开始循环
function utils:team/lib/step
