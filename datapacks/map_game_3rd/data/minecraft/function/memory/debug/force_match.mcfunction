##
## 记忆配对：调试强制让两张牌配对成功（翻开并标记已配对、剩余对数 -1；执行者为在局玩家时 +1 分）
## 用法：/function memory/debug/force_match {card1:1,card2:2}
##
$scoreboard players set memory.tmp.first board $(card1)
$scoreboard players set memory.tmp.second board $(card2)
scoreboard players set memory.setting.valid board 0
execute if score memory.tmp.first board matches 1..16 if score memory.tmp.second board matches 1..16 run scoreboard players set memory.setting.valid board 1
execute if score memory.tmp.first board = memory.tmp.second board run scoreboard players set memory.setting.valid board 0
execute if score memory.setting.valid board matches 0 run return run tellraw @s ["§c[记忆配对调试] 卡牌编号需为 1..16 且两张不同。"]
scoreboard players set memory.tmp.val board 3
scoreboard players operation memory.tmp.i board = memory.tmp.first board
function minecraft:memory/card/set_st
function minecraft:memory/card/uncover
scoreboard players operation memory.tmp.i board = memory.tmp.second board
function minecraft:memory/card/set_st
function minecraft:memory/card/uncover
scoreboard players remove memory.pairs_left board 1
execute if entity @s[team=memory,tag=memory.current] run scoreboard players add @s number 1
$tellraw @s ["§a[记忆配对调试] 已强制配对成功：牌 $(card1) 与牌 $(card2)。"]
execute if score memory.pairs_left board matches ..0 if score memory.state state matches 5 run return run function minecraft:memory/round/finish
