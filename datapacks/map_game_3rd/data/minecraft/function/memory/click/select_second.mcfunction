##
## 记忆配对：选择第二张牌并判定（执行者 = 玩家；memory.tmp.i = 第二张牌编号）
##
# 保存两张牌编号
scoreboard players operation memory.tmp.first board = @s memory.sel
scoreboard players operation memory.tmp.second board = memory.tmp.i board

# 锁定并翻开第二张牌
scoreboard players set memory.tmp.val board 1
function minecraft:memory/card/set_st
function minecraft:memory/card/uncover
execute at @s run playsound minecraft:item.book.page_turn player @s ~ ~ ~ 0.8 1.6

# 读取第一张牌与第二张牌的牌对编号
scoreboard players operation memory.tmp.i board = memory.tmp.first board
function minecraft:memory/card/load_pair
scoreboard players operation memory.tmp.pair1 board = memory.tmp.pair board
scoreboard players operation memory.tmp.i board = memory.tmp.second board
function minecraft:memory/card/load_pair
scoreboard players operation memory.tmp.pair2 board = memory.tmp.pair board

# 清空本玩家已选第一张牌
scoreboard players set @s memory.sel 0

# 判定：相同牌对 -> 配对成功，否则答错
execute if score memory.tmp.pair1 board = memory.tmp.pair2 board run return run function minecraft:memory/click/match_ok
function minecraft:memory/click/mismatch
