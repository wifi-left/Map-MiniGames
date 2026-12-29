##
## 记忆配对：调试强制让两张牌答错（展示约 1.5 秒后盖回；执行者为在局玩家时 -1 分并冷却 2 秒）
## 用法：/function memory/debug/force_mismatch {card1:1,card2:2}
##
$scoreboard players set memory.tmp.first board $(card1)
$scoreboard players set memory.tmp.second board $(card2)
scoreboard players set memory.setting.valid board 0
execute if score memory.tmp.first board matches 1..16 if score memory.tmp.second board matches 1..16 run scoreboard players set memory.setting.valid board 1
execute if score memory.tmp.first board = memory.tmp.second board run scoreboard players set memory.setting.valid board 0
execute if score memory.setting.valid board matches 0 run return run tellraw @s ["§c[记忆配对调试] 卡牌编号需为 1..16 且两张不同。"]
scoreboard players operation memory.tmp.i board = memory.tmp.first board
scoreboard players operation memory.tmp.val board = memory.cfg.rev_ticks board
function minecraft:memory/card/set_rev
scoreboard players set memory.tmp.val board 2
function minecraft:memory/card/set_st
function minecraft:memory/card/uncover
scoreboard players operation memory.tmp.i board = memory.tmp.second board
scoreboard players operation memory.tmp.val board = memory.cfg.rev_ticks board
function minecraft:memory/card/set_rev
scoreboard players set memory.tmp.val board 2
function minecraft:memory/card/set_st
function minecraft:memory/card/uncover
execute if entity @s[tag=memory.current] if score @s number matches 1.. run scoreboard players remove @s number 1
execute if entity @s[tag=memory.current] run scoreboard players operation @s memory.cd = memory.cfg.cd_ticks board
$tellraw @s ["§a[记忆配对调试] 已强制答错：牌 $(card1) 与牌 $(card2)（展示与冷却已开始）。"]
