##
## 盲盒拍卖会：选出档案 marker 中当前未排名玩家的最高金币组，赋同名次并输出前 5 名排行
##
execute in minecraft:overworld unless entity @e[tag=auction.marker,tag=!auction.ranked] run return 0

scoreboard players set auction.rank.best board -1
execute in minecraft:overworld as @e[tag=auction.marker,tag=!auction.ranked] run function minecraft:auction/rank/find_best
execute in minecraft:overworld as @e[tag=auction.marker,tag=!auction.ranked] if score @s auction.gold = auction.rank.best board run tag @s add auction.rank.new

execute in minecraft:overworld as @e[tag=auction.marker,tag=auction.rank.new] run scoreboard players operation @s auction.rank = auction.rank.pos board
execute in minecraft:overworld if score auction.rank.pos board matches ..5 as @e[tag=auction.marker,tag=auction.rank.new] run tellraw @a[team=auction] [{"text":"§6§l第 ","color":"gold"},{"score":{"name":"@s","objective":"auction.rank"},"color":"yellow"},{"text":" 名 ","color":"gold"},{"nbt":"data.name","entity":"@s","color":"yellow","interpret":true},{"text":" §7金币 §6","color":"gray"},{"score":{"name":"@s","objective":"auction.gold"},"color":"gold"},{"text":" §7（拍得 ","color":"gray"},{"score":{"name":"@s","objective":"auction.wins"},"color":"aqua"},{"text":" 件）","color":"gray"}]

execute in minecraft:overworld as @e[tag=auction.marker,tag=auction.rank.new] run tag @s add auction.ranked
execute in minecraft:overworld as @e[tag=auction.marker,tag=auction.rank.new] run scoreboard players add auction.rank.pos board 1
execute in minecraft:overworld run tag @e[tag=auction.marker,tag=auction.rank.new] remove auction.rank.new
function minecraft:auction/rank/step
