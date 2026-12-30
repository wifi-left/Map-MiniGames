##
## 工坊大师：组队模式下把单名玩家放入其所在队伍的共享工坊（执行者为玩家）
## 同一 slot 的队友共享同一个队伍档案 marker（以 workshop.idx 关联）与任务进度
##
tag @s add workshop.session
tag @s add workshop.wave
tag @s remove workshop.queued
scoreboard players reset @s workshop.q
scoreboard players set @s workshop.done 0
scoreboard players set @s workshop.score 0
scoreboard players set @s workshop.time 0
scoreboard players set @s workshop.cd 0
function workshop/group/ensure_marker
function workshop/group/tag_slot
clear @s
effect clear @s
recipe take @s *
function workshop/recipes/give
gamemode adventure @s
function workshop/station/coords
function workshop/station/tp_spread
function workshop/display/refresh_self
