##
## 打地鼠（whack）：默认配置（由 map_main/setup 每次 /reload 调用；只补默认值，不覆盖设置/进行中状态）
## 说明：仅使用公共 state / board / number / temp，另在开局 start 临时创建 whack.cd 计分项（结束时删除）
##  - state：whack.state 存游戏状态
##  - board：假名 holder 存配置、运行时值与 16 个洞口状态
##  - number：玩家名 holder 存个人总分（排名依据）
##  - whack.cd：临时计分项（玩家名 holder 存炸弹冷却剩余刻）
##
scoreboard players add whack.state state 0

# 玩法配置（只补缺失）
execute unless score whack.limit board matches 1.. run scoreboard players set whack.limit board 90
execute unless score whack.cfg.prep_seconds board matches 1.. run scoreboard players set whack.cfg.prep_seconds board 5
execute unless score whack.cfg.min_players board matches 1.. run scoreboard players set whack.cfg.min_players board 2
execute unless score whack.cfg.target_life board matches 1.. run scoreboard players set whack.cfg.target_life board 40
execute if score whack.cfg.target_life board matches 30 run scoreboard players set whack.cfg.target_life board 40
execute if score whack.cfg.target_life board matches 60 run scoreboard players set whack.cfg.target_life board 40
execute unless score whack.cfg.bomb_cd board matches 1.. run scoreboard players set whack.cfg.bomb_cd board 20
execute unless score whack.cfg.spawn_hi0 board matches 1.. run scoreboard players set whack.cfg.spawn_hi0 board 24
execute unless score whack.cfg.spawn_lo0 board matches 1.. run scoreboard players set whack.cfg.spawn_lo0 board 16
execute unless score whack.cfg.spawn_hi1 board matches 1.. run scoreboard players set whack.cfg.spawn_hi1 board 10
execute unless score whack.cfg.spawn_lo1 board matches 1.. run scoreboard players set whack.cfg.spawn_lo1 board 7
execute unless score whack.cfg.rank_interval board matches 1.. run scoreboard players set whack.cfg.rank_interval board 15

# 运行时共享值：只确保存在，不覆盖进行中的值
execute unless score whack.phase board matches 0.. run scoreboard players set whack.phase board 0
execute unless score whack.time board matches 0.. run scoreboard players set whack.time board 0
execute unless score whack.elapsed board matches 0.. run scoreboard players set whack.elapsed board 0
execute unless score whack.active board matches 0.. run scoreboard players set whack.active board 0
execute unless score whack.spawn.timer board matches -2147483648.. run scoreboard players set whack.spawn.timer board 0
execute unless score whack.spawn.attempts board matches 0.. run scoreboard players set whack.spawn.attempts board 0
execute unless score whack.pcount board matches 0.. run scoreboard players set whack.pcount board 0
execute unless score whack.rank.timer board matches 0.. run scoreboard players set whack.rank.timer board 0
