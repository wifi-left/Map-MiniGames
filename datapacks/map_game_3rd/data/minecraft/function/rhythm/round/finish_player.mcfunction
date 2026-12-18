##
## 节奏回响：处理一名通关玩家（执行者为完成最大长度序列的存活玩家）
##
execute if score rhythm.state state matches 100 run return 0
scoreboard players add rhythm.fin_count board 1

# 通关用时 = 本轮限时 - 当前剩余倒计时
scoreboard players operation @s rhythm.finish = rhythm.limit board
scoreboard players operation @s rhythm.finish -= rhythm.phase board

# 标记通关并转为旁观
tag @s remove rhythm.alive
tag @s remove rhythm.passed
tag @s add rhythm.finished
function minecraft:rhythm/item/clear_self
gamemode spectator @s
execute in minecraft:overworld run tp @s -452 -60 340 0 0

# 同步档案并提示（用时按 tick 换算为秒展示）
execute if score @s rhythm.idx matches 0.. run function minecraft:rhythm/state/entry_snapshot
data modify storage rhythm:temp row set value {finished:1b,time:0}
execute store result storage rhythm:temp row.time int 1 run scoreboard players get @s rhythm.finish
function minecraft:rhythm/over/fmt_time
tellraw @a[team=rhythm] [{"selector":"@s"},{"text":" §a成功复现 "},{"score":{"name":"rhythm.len","objective":"board"},"color":"green"},{"text":" 音，用时 §b"},{"nbt":"row.time_text","storage":"rhythm:temp","color":"aqua"},{"text":" §a秒！"}]
execute at @s run playsound ui.toast.challenge_complete master @a[team=rhythm] ~ ~ ~ 1 1 1
