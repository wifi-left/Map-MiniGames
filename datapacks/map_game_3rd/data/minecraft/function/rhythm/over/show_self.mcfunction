##
## 节奏回响：向在线参与者输出自己的名次与成绩（执行者为玩家）
##
execute unless score @s rhythm.idx matches 0.. run return 0
data modify storage rhythm:temp self_idx set value {idx:0}
execute store result storage rhythm:temp self_idx.idx int 1 run scoreboard players get @s rhythm.idx
function minecraft:rhythm/over/load_row with storage rhythm:temp self_idx

# 名字兜底与通关用时换算
execute if data storage rhythm:temp row{name:""} run data modify storage rhythm:temp row.name set value "未知玩家"
execute unless data storage rhythm:temp row.name run data modify storage rhythm:temp row.name set value "未知玩家"
function minecraft:rhythm/over/fmt_time

# 写回玩家计分板名次（便于状态核对）
execute store result score @s rhythm.rank run data get storage rhythm:temp row.rank

execute if data storage rhythm:temp row{finished:1b} run tellraw @s [{"text":"§e你的成绩：§6§l第 "},{"nbt":"row.rank","storage":"rhythm:temp","color":"gold","bold":true},{"text":"§r 名 §7| §e到达 §6第 "},{"nbt":"row.reached","storage":"rhythm:temp","color":"gold"},{"text":" §6轮 §7| §a已通关 §7| §b用时 "},{"nbt":"row.time_text","storage":"rhythm:temp","color":"aqua"},{"text":" §b秒"}]
execute unless data storage rhythm:temp row{finished:1b} run tellraw @s [{"text":"§e你的成绩：§6§l第 "},{"nbt":"row.rank","storage":"rhythm:temp","color":"gold","bold":true},{"text":"§r 名 §7| §e到达 §6第 "},{"nbt":"row.reached","storage":"rhythm:temp","color":"gold"},{"text":" §6轮 §7| §c未通关"}]
