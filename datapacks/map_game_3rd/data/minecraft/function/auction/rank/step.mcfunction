##
## 盲盒拍卖会：选出当前未排名玩家中的最高金币组，赋同名次并输出前 5 名排行
##
execute unless entity @a[tag=auction.play,tag=!auction.ranked] run return 0

scoreboard players set auction.rank.best board -1
execute as @a[tag=auction.play,tag=!auction.ranked] run function minecraft:auction/rank/find_best
execute as @a[tag=auction.play,tag=!auction.ranked] if score @s auction.gold = auction.rank.best board run tag @s add auction.rank.new

execute as @a[tag=auction.rank.new] run scoreboard players operation @s auction.rank = auction.rank.pos board
execute if score auction.rank.pos board matches ..5 as @a[tag=auction.rank.new] run tellraw @a[team=auction] [{"text":"§6§l第 ","color":"gold"},{"score":{"name":"@s","objective":"auction.rank"},"color":"yellow"},{"text":" 名 ","color":"gold"},{"selector":"@s","color":"yellow"},{"text":" §7金币 §6","color":"gray"},{"score":{"name":"@s","objective":"auction.gold"},"color":"gold"},{"text":" §7（拍得 ","color":"gray"},{"score":{"name":"@s","objective":"auction.wins"},"color":"aqua"},{"text":" 件）","color":"gray"}]

execute as @a[tag=auction.rank.new] run tag @s add auction.ranked
execute as @a[tag=auction.rank.new] run scoreboard players add auction.rank.pos board 1
tag @a[tag=auction.rank.new] remove auction.rank.new
function minecraft:auction/rank/step
