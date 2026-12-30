##
## 工坊大师：把队伍档案 marker 的进度镜像到所有在线队友（含离场保留 idx 的本场成员）
##
scoreboard players operation workshop.sync.idx board = @s workshop.idx
scoreboard players operation workshop.sync.done board = @s workshop.done
scoreboard players operation workshop.sync.score board = @s workshop.score
scoreboard players operation workshop.sync.time board = @s workshop.time
execute as @a[tag=workshop.session] if score @s workshop.idx = workshop.sync.idx board run function workshop/group/apply_mirror
