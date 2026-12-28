##
## 执行者 = 玩家 @s；移除其名下的赃物追踪 marker（交付/击倒/丢弃/回收时调用）
##
execute store result score UUID.target.0 temp run data get entity @s UUID[0]
execute store result score UUID.target.1 temp run data get entity @s UUID[1]
execute store result score UUID.target.2 temp run data get entity @s UUID[2]
execute store result score UUID.target.3 temp run data get entity @s UUID[3]
execute in minecraft:overworld as @e[type=marker,tag=gemheist.stolen.track] run function minecraft:gemheist/gem/stolen_untrack_check
