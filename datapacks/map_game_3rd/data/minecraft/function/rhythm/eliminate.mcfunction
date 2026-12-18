##
## 节奏回响：淘汰执行者玩家（执行者为被淘汰玩家）
## 保留 rhythm.play 与 rhythm.reached 供排名与清理
##
execute unless entity @s[team=rhythm,tag=rhythm.alive] run return 0

# 同步当前成绩到档案（保留到达轮次）
execute if score @s rhythm.idx matches 0.. run function minecraft:rhythm/state/entry_snapshot

# 清理物品、标记淘汰并转为旁观
function minecraft:rhythm/item/clear_self
tag @s remove rhythm.alive
tag @s remove rhythm.passed
tag @s add rhythm.out
tag @s add rhythm.failed
gamemode spectator @s
execute in minecraft:overworld run tp @s -452 -60 340 0 0

# 提示与音效
tellraw @s [{"text":"§c你被淘汰了！§7到达轮次：§e"},{"score":{"name":"@s","objective":"rhythm.reached"}},{"text":" §7轮"}]
execute at @s run playsound entity.villager.death player @s ~ ~ ~ 1 0.8 1
