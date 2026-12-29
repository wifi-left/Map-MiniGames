##
## 记忆配对：配对成功（执行者 = 玩家；memory.tmp.first / memory.tmp.second = 两张牌编号）
##
scoreboard players add @s number 1
scoreboard players remove memory.pairs_left board 1

# 两张牌标记为已配对（st=3，保持翻开且永久锁定）
scoreboard players set memory.tmp.val board 3
scoreboard players operation memory.tmp.i board = memory.tmp.first board
function minecraft:memory/card/set_st
scoreboard players operation memory.tmp.i board = memory.tmp.second board
function minecraft:memory/card/set_st

execute at @s run playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 1 1.5
execute at @s run particle minecraft:happy_villager ~ ~1 ~ 0.4 0.4 0.4 0 10

# 全部 8 对配对完成 -> 提前结束本轮
execute if score memory.pairs_left board matches ..0 run return run function minecraft:memory/round/finish
