##
## 假方块：每秒把数量补齐到上限（40）
## 每次最多补 5 个，避免同一 tick 内大量 spreadplayers 造成卡顿；
## 这样开局 8 秒内就能铺满，而不是原来每秒只加一个。
##
scoreboard players set hide.anicount board 0
execute as @e[tag=hide.animals] run scoreboard players add hide.anicount board 1
scoreboard players set hide.anicount.need board 40
scoreboard players operation hide.anicount.need board -= hide.anicount board
execute if score hide.anicount.need board matches 6.. run scoreboard players set hide.anicount.need board 5
execute if score hide.anicount.need board matches 1.. run function hideseek/during/spawnanimal_loop
