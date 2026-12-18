
##
## 方块扫雷：共享配置数据（由 map_main/setup 每次 reload 调用）
## 初始值集中在此维护；只补默认值，避免 /reload 覆盖进行中的对局或手动配置。
##

scoreboard players add sweeper.state state 0

# 默认档位（1=5×5 3雷 30秒；2=9×9 10雷 60秒；3=15×15 28雷 120秒）与每人回合数
execute unless score sweeper.level board matches 1..3 run scoreboard players set sweeper.level board 2
execute unless score sweeper.rounds board matches 1..3 run scoreboard players set sweeper.rounds board 1

# 三档难度配置
execute unless score sweeper.cfg.l1.size board matches 1.. run scoreboard players set sweeper.cfg.l1.size board 5
execute unless score sweeper.cfg.l1.mines board matches 0.. run scoreboard players set sweeper.cfg.l1.mines board 3
execute unless score sweeper.cfg.l1.limit board matches 1.. run scoreboard players set sweeper.cfg.l1.limit board 60
execute unless score sweeper.cfg.l2.size board matches 1.. run scoreboard players set sweeper.cfg.l2.size board 9
execute unless score sweeper.cfg.l2.mines board matches 0.. run scoreboard players set sweeper.cfg.l2.mines board 10
execute unless score sweeper.cfg.l2.limit board matches 1.. run scoreboard players set sweeper.cfg.l2.limit board 120
execute unless score sweeper.cfg.l3.size board matches 1.. run scoreboard players set sweeper.cfg.l3.size board 15
execute unless score sweeper.cfg.l3.mines board matches 0.. run scoreboard players set sweeper.cfg.l3.mines board 28
execute unless score sweeper.cfg.l3.limit board matches 1.. run scoreboard players set sweeper.cfg.l3.limit board 240

# 阶段时长（tick）
execute unless score sweeper.cfg.prep_ticks board matches 1.. run scoreboard players set sweeper.cfg.prep_ticks board 100
execute unless score sweeper.cfg.transition_ticks board matches 1.. run scoreboard players set sweeper.cfg.transition_ticks board 60
execute unless score sweeper.cfg.over_ticks board matches 1.. run scoreboard players set sweeper.cfg.over_ticks board 100
