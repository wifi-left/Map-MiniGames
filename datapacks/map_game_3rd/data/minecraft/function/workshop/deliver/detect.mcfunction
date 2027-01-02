##
## 工坊大师：交付台交互实体右键检测（执行者为 interaction 实体）
## 读取 interaction.player UUID，找到对应波次玩家并交给 click 处理
##
execute unless data entity @s interaction.player run return 0
execute store result score UUID.target.0 temp run data get entity @s interaction.player[0]
execute store result score UUID.target.1 temp run data get entity @s interaction.player[1]
execute store result score UUID.target.2 temp run data get entity @s interaction.player[2]
execute store result score UUID.target.3 temp run data get entity @s interaction.player[3]
data remove entity @s interaction
tag @a[team=workshop,scores={workshop.slot=0..15}] remove workshop.clicker
execute as @a[team=workshop,scores={workshop.slot=0..15}] run function workshop/deliver/match_uuid
execute as @a[tag=workshop.clicker] run function workshop/deliver/click
tag @a[tag=workshop.clicker] remove workshop.clicker
