##
## 蓝图筑造：按可用样板数量随机抽取样板序号 1..N（执行者为玩家）
## 调用前需先设置 blueprint.tmp.sample.max board = 样板数量
##
execute store result score blueprint.tmp.sample.r board run random value 0..999999
execute store result score blueprint.tmp.sample.t board run time query gametime
scoreboard players operation blueprint.tmp.sample.t board %= blueprint.tmp.sample.max board
scoreboard players operation blueprint.tmp.sample.r board %= blueprint.tmp.sample.max board
scoreboard players operation blueprint.tmp.sample.r board += blueprint.tmp.sample.t board
scoreboard players operation blueprint.tmp.sample.r board %= blueprint.tmp.sample.max board
scoreboard players add blueprint.tmp.sample.r board 1
scoreboard players operation @s blueprint.sample = blueprint.tmp.sample.r board
