##
## 执行者 = 赃物追踪 marker（@s）；核对持有者是否仍在线且仍携带该赃物，不在场则回收
##
execute store result score UUID.target.0 temp run data get entity @s data.owner[0]
execute store result score UUID.target.1 temp run data get entity @s data.owner[1]
execute store result score UUID.target.2 temp run data get entity @s data.owner[2]
execute store result score UUID.target.3 temp run data get entity @s data.owner[3]
tag @a remove gemheist.stolen.holder
execute as @a[team=gemheist.red,tag=gemheist.carry.stolen,gamemode=adventure] run function minecraft:gemheist/gem/track_match_player
execute as @a[team=gemheist.blue,tag=gemheist.carry.stolen,gamemode=adventure] run function minecraft:gemheist/gem/track_match_player
execute as @a[team=gemheist.yellow,tag=gemheist.carry.stolen,gamemode=adventure] run function minecraft:gemheist/gem/track_match_player
execute as @a[team=gemheist.green,tag=gemheist.carry.stolen,gamemode=adventure] run function minecraft:gemheist/gem/track_match_player
tag @s remove gemheist.stolen.lost
execute unless entity @a[tag=gemheist.stolen.holder] run tag @s add gemheist.stolen.lost
tag @a remove gemheist.stolen.holder
execute if entity @s[tag=gemheist.stolen.lost] run function minecraft:gemheist/gem/track_recover
