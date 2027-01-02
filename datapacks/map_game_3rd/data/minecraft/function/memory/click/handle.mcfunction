##
## 记忆配对：处理卡牌 interaction 实体右键（执行者 = interaction 实体 @s）
## 读取点击者 UUID、读取牌编号并转交玩家执行选牌
##
execute unless data entity @s interaction.player run return 0
execute store result score UUID.target.0 temp run data get entity @s interaction.player[0]
execute store result score UUID.target.1 temp run data get entity @s interaction.player[1]
execute store result score UUID.target.2 temp run data get entity @s interaction.player[2]
execute store result score UUID.target.3 temp run data get entity @s interaction.player[3]
data remove entity @s interaction
tag @a[team=memory] remove memory.clicker
execute as @a[team=memory] run function minecraft:memory/click/match

# 读取本张牌编号（1..16）
execute store result score memory.tmp.i board run data get entity @s data.memory.card

# 仅对局进行中（状态 5）且点击者为当前玩家才可选牌
execute unless score memory.state state matches 5 run return 0
execute unless entity @a[team=memory,tag=memory.clicker,tag=memory.current,gamemode=adventure] run return 0
execute if entity @a[team=memory,tag=memory.clicker,scores={memory.cd=1..}] run return 0

# 仅未锁定的盖牌可选（st=0）
function minecraft:memory/card/load_st
execute unless score memory.tmp.st board matches 0 run return 0

execute as @a[team=memory,tag=memory.clicker] run function minecraft:memory/click/select
