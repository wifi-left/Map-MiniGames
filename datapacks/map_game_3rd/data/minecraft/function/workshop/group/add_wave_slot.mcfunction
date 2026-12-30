##
## 工坊大师：给玩家写入当前队伍槽位并标记为上场（group 专用）
##
scoreboard players operation @s workshop.slot = workshop.assign.slot board
tag @s add workshop.wave
tag @s remove workshop.queued
scoreboard players reset @s workshop.q
