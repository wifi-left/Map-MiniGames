##
## 阳光守卫战：解析 interaction 实体的右键点击者 UUID（执行者 = interaction 实体 @s）
## 成功后给点击者打上临时标签 sunward.clicker
##
execute unless data entity @s interaction.player run return 0
execute store result score UUID.target.0 temp run data get entity @s interaction.player[0]
execute store result score UUID.target.1 temp run data get entity @s interaction.player[1]
execute store result score UUID.target.2 temp run data get entity @s interaction.player[2]
execute store result score UUID.target.3 temp run data get entity @s interaction.player[3]
data remove entity @s interaction
tag @a[team=sunward] remove sunward.clicker
execute as @a[team=sunward,gamemode=adventure] run function minecraft:sunward/interact/match
