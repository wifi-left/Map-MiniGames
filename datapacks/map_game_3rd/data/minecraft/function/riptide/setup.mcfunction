##
## 激流回旋（riptide）：默认配置（由 map_main/setup 与 reset 调用；只补默认值，不覆盖设置/进行中状态）
##
scoreboard players add riptide.state state 0

# 圈数设置：默认 3 圈，告示牌循环 1/2/3/5
execute unless score riptide.laps board matches 1 unless score riptide.laps board matches 2 unless score riptide.laps board matches 3 unless score riptide.laps board matches 5 run scoreboard players set riptide.laps board 3

# 准备倒计时（秒）：默认 5
execute unless score riptide.cfg.prep board matches 1.. run scoreboard players set riptide.cfg.prep board 5

# 每局时长（秒）：默认 240，告示牌循环 180/240/300/360/420/480
execute unless score riptide.limit board matches 180 unless score riptide.limit board matches 240 unless score riptide.limit board matches 300 unless score riptide.limit board matches 360 unless score riptide.limit board matches 420 unless score riptide.limit board matches 480 run scoreboard players set riptide.limit board 240

# 运行时共享板值：只确保存在，不覆盖进行中的值
execute unless score riptide.time board matches 0.. run scoreboard players set riptide.time board 0
execute unless score riptide.elapsed board matches 0.. run scoreboard players set riptide.elapsed board 0
execute unless score riptide.prep board matches 0.. run scoreboard players set riptide.prep board 0
# 冒险模式准备阶段固定 5 秒的剩余秒数（运行时值）
execute unless score riptide.adprep board matches 0.. run scoreboard players set riptide.adprep board 0
execute unless score riptide.finish.count board matches 0.. run scoreboard players set riptide.finish.count board 0
execute unless score riptide.finish.tmp board matches 0.. run scoreboard players set riptide.finish.tmp board 0
execute unless score riptide.active board matches 0.. run scoreboard players set riptide.active board 0
execute unless score riptide.pcount board matches 0.. run scoreboard players set riptide.pcount board 0
