## 执行者 = interaction 实体；读取 interaction.player 并给对应点击玩家打上 gemheist.clicker
execute unless data entity @s interaction.player run return 0
execute store result score UUID.target.0 temp run data get entity @s interaction.player[0]
execute store result score UUID.target.1 temp run data get entity @s interaction.player[1]
execute store result score UUID.target.2 temp run data get entity @s interaction.player[2]
execute store result score UUID.target.3 temp run data get entity @s interaction.player[3]
data remove entity @s interaction
tag @a[team=gemheist.red] remove gemheist.clicker
tag @a[team=gemheist.blue] remove gemheist.clicker
tag @a[team=gemheist.yellow] remove gemheist.clicker
tag @a[team=gemheist.green] remove gemheist.clicker
execute as @a[team=gemheist.red] run function minecraft:gemheist/interact/match_uuid
execute as @a[team=gemheist.blue] run function minecraft:gemheist/interact/match_uuid
execute as @a[team=gemheist.yellow] run function minecraft:gemheist/interact/match_uuid
execute as @a[team=gemheist.green] run function minecraft:gemheist/interact/match_uuid
