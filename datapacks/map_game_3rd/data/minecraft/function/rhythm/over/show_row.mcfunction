##
## 节奏回响：输出当前展示行（storage rhythm:temp row）的排名信息（前 5 名广播）
##
# 名字缺失/为空时兜底
execute if data storage rhythm:temp row{name:""} run data modify storage rhythm:temp row.name set value "未知玩家"
execute unless data storage rhythm:temp row.name run data modify storage rhythm:temp row.name set value "未知玩家"

# 通关用时换算为秒（未通关不生成）
function minecraft:rhythm/over/fmt_time

execute if data storage rhythm:temp row{finished:1b} run tellraw @a[team=rhythm] [{"text":"§6§l第 "},{"nbt":"row.rank","storage":"rhythm:temp","color":"gold","bold":true},{"text":"§r 名 §e"},{"nbt":"row.name","storage":"rhythm:temp","color":"yellow"},{"text":" §7| §e到达 §6第 "},{"nbt":"row.reached","storage":"rhythm:temp","color":"gold"},{"text":" §6轮 §7| §a已通关 §7| §b用时 "},{"nbt":"row.time_text","storage":"rhythm:temp","color":"aqua"},{"text":" §b秒"}]
execute unless data storage rhythm:temp row{finished:1b} run tellraw @a[team=rhythm] [{"text":"§6§l第 "},{"nbt":"row.rank","storage":"rhythm:temp","color":"gold","bold":true},{"text":"§r 名 §e"},{"nbt":"row.name","storage":"rhythm:temp","color":"yellow"},{"text":" §7| §e到达 §6第 "},{"nbt":"row.reached","storage":"rhythm:temp","color":"gold"},{"text":" §6轮 §7| §c未通关"}]
