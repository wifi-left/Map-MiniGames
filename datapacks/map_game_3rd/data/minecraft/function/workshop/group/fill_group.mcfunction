##
## 工坊大师：向当前组（workshop.gcur）填入玩家直至达到本组容量 workshop.group.curcap 或池子取空
##
scoreboard players set workshop.group.cnt board 0
execute as @a[tag=workshop.gcur] run scoreboard players add workshop.group.cnt board 1
execute if score workshop.group.cnt board >= workshop.group.curcap board run return 0
execute unless entity @a[tag=workshop.gpool] run return 0

# 剩余空位写入 team.room 供 party_pick 使用
scoreboard players operation team.room board = workshop.group.curcap board
scoreboard players operation team.room board -= workshop.group.cnt board
tag @a remove team.batch
data modify storage minecraft:team_tmp squad set value {sel:"@a[tag=workshop.gpool]"}
function minecraft:team/api/party_pick with storage minecraft:team_tmp squad
execute unless entity @a[tag=team.batch] run tag @r[tag=workshop.gpool] add team.batch

tag @a[tag=team.batch] add workshop.gcur
tag @a[tag=team.batch] remove workshop.gpool
execute as @a[tag=team.batch] run scoreboard players operation @s workshop.q = workshop.group.g board
tag @a[tag=team.batch] remove team.batch
return run function workshop/group/fill_group
