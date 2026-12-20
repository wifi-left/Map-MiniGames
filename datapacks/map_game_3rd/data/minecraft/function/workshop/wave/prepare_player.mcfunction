##
## 工坊大师：把执行者放入其工坊（清物品/效果、冒险模式、传送站位、刷新展示）
##
tag @s add workshop.session
tag @s add workshop.wave
tag @s remove workshop.queued
scoreboard players reset @s workshop.q
scoreboard players reset @s workshop.idx
scoreboard players set @s workshop.done 0
scoreboard players set @s workshop.score 0
scoreboard players set @s workshop.time 0
scoreboard players set @s workshop.cd 0
clear @s
effect clear @s
recipe take @s *
function workshop/recipes/give
gamemode adventure @s
function workshop/station/coords
function workshop/station/tp with storage workshop:tmp st
function workshop/display/refresh_self
