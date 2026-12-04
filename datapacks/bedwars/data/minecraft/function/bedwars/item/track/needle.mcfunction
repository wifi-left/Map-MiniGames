# 追踪指南针：把主手/副手那一份的指针目标更新到该队最近的存活玩家
# 参数 team / slot / name / color（slot = weapon.mainhand 或 weapon.offhand）
tag @s add bw.track.holder
tag @e[tag=bw.track.target] remove bw.track.target
$tag @a[team=bw.$(team),tag=bw.play,tag=!bw.track.holder,sort=nearest,limit=1] add bw.track.target
tag @s remove bw.track.holder

# 没人在线：保持原来的指向
execute unless entity @e[tag=bw.track.target,limit=1] run return 0

execute store result score bw.track.nx board run data get entity @e[tag=bw.track.target,limit=1] Pos[0]
execute store result score bw.track.ny board run data get entity @e[tag=bw.track.target,limit=1] Pos[1]
execute store result score bw.track.nz board run data get entity @e[tag=bw.track.target,limit=1] Pos[2]

data modify storage minecraft:utils_tmp needle set value {}
execute store result storage minecraft:utils_tmp needle.x int 1 run scoreboard players get bw.track.nx board
execute store result storage minecraft:utils_tmp needle.y int 1 run scoreboard players get bw.track.ny board
execute store result storage minecraft:utils_tmp needle.z int 1 run scoreboard players get bw.track.nz board
$data modify storage minecraft:utils_tmp needle.slot set value "$(slot)"
$data modify storage minecraft:utils_tmp needle.team set value "$(team)"
$data modify storage minecraft:utils_tmp needle.name set value "$(name)"
$data modify storage minecraft:utils_tmp needle.color set value "$(color)"
function minecraft:bedwars/item/track/needle_apply with storage minecraft:utils_tmp needle

tag @e[tag=bw.track.target] remove bw.track.target
