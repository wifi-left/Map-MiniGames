# 僵尸潮：给每支还有床的队伍在自己的基地刷一组僵尸
# 刻意「不给队伍标签」——僵尸因此会攻击范围内所有玩家（含本队），符合「基地被骚扰」的设定
execute if score bw.team.n board matches 1.. if score bd.red state matches 1.. at @e[tag=bw.bed.red,limit=1] run function minecraft:bedwars/special/zombie_group
execute if score bw.team.n board matches 2.. if score bd.blue state matches 1.. at @e[tag=bw.bed.blue,limit=1] run function minecraft:bedwars/special/zombie_group
execute if score bw.team.n board matches 3.. if score bd.yellow state matches 1.. at @e[tag=bw.bed.yellow,limit=1] run function minecraft:bedwars/special/zombie_group
execute if score bw.team.n board matches 5.. if score bd.orange state matches 1.. at @e[tag=bw.bed.orange,limit=1] run function minecraft:bedwars/special/zombie_group
execute if score bw.team.n board matches 6.. if score bd.black state matches 1.. at @e[tag=bw.bed.black,limit=1] run function minecraft:bedwars/special/zombie_group
execute if score bw.team.n board matches 7.. if score bd.white state matches 1.. at @e[tag=bw.bed.white,limit=1] run function minecraft:bedwars/special/zombie_group
execute if score bw.team.n board matches 8.. if score bd.pink state matches 1.. at @e[tag=bw.bed.pink,limit=1] run function minecraft:bedwars/special/zombie_group
execute if score bw.team.n board matches 4.. if score bd.green state matches 1.. at @e[tag=bw.bed.green,limit=1] run function minecraft:bedwars/special/zombie_group

scoreboard players set bw.zombie.t board 120
tellraw @a[tag=bw.play] ["§4僵尸潮来袭！§7每个基地都被僵尸包围了"]
playsound minecraft:entity.zombie.ambient player @a[tag=bw.play] ~ ~ ~ 1 0.6 1
