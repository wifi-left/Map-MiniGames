##
## 记忆配对：玩家点击一张可用牌（执行者 = 玩家；memory.tmp.i = 牌编号；memory.tmp.st = 0）
##
execute unless score memory.state state matches 5 run return 0
execute unless entity @s[tag=memory.current,tag=memory.play,gamemode=adventure] run return 0
execute if score @s memory.cd matches 1.. run return 0

# 已有第一张牌 -> 选第二张并立即判定
execute if score @s memory.sel matches 1..16 run return run function minecraft:memory/click/select_second

# 首次选牌：记录第一张牌编号，锁定并翻开
scoreboard players operation @s memory.sel = memory.tmp.i board
scoreboard players set memory.tmp.val board 1
function minecraft:memory/card/set_st
function minecraft:memory/card/uncover
execute at @s run playsound minecraft:item.book.page_turn player @s ~ ~ ~ 0.8 1.4
