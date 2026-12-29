##
## 记忆配对：配对失败（执行者 = 玩家；memory.tmp.first / memory.tmp.second = 两张牌编号）
##
# 扣 1 分，最低 0 分
execute if score @s number matches 1.. run scoreboard players remove @s number 1

# 两张牌进入约 1.5 秒展示状态（st=2，rev=30 刻）
scoreboard players operation memory.tmp.i board = memory.tmp.first board
scoreboard players operation memory.tmp.val board = memory.cfg.rev_ticks board
function minecraft:memory/card/set_rev
scoreboard players set memory.tmp.val board 2
function minecraft:memory/card/set_st

scoreboard players operation memory.tmp.i board = memory.tmp.second board
scoreboard players operation memory.tmp.val board = memory.cfg.rev_ticks board
function minecraft:memory/card/set_rev
scoreboard players set memory.tmp.val board 2
function minecraft:memory/card/set_st

# 玩家进入 2 秒冷却（40 刻）
scoreboard players operation @s memory.cd = memory.cfg.cd_ticks board
execute at @s run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 1 1.2
