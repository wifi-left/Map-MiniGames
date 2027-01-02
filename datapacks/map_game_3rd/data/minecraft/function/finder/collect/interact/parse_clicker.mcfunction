##
## 采蜜大作战：解析交互实体点击者（执行者 = interaction 实体）
## 读取 interaction.player 并给对应玩家打 finder.clicker，然后清除 NBT
##
execute unless data entity @s interaction.player run return 0
execute store result score UUID.target.0 temp run data get entity @s interaction.player[0]
execute store result score UUID.target.1 temp run data get entity @s interaction.player[1]
execute store result score UUID.target.2 temp run data get entity @s interaction.player[2]
execute store result score UUID.target.3 temp run data get entity @s interaction.player[3]
data remove entity @s interaction
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.clicker
tag @a[team=finder,scores={finder.score=-2147483648..}] remove finder.click.ok
execute as @a[team=finder,scores={finder.score=-2147483648..}] run function minecraft:finder/collect/interact/match_uuid
