##
## 收集类游戏（finder）：共享配置（由 map_main/setup 与 reset 调用）
## 只补默认值，不覆盖告示牌设置或进行中的状态
##

# 模式：0 彩蛋猎人、1 采蜜大作战（默认彩蛋猎人）
execute unless score finder.mode board matches 0 unless score finder.mode board matches 1 run scoreboard players set finder.mode board 0

# 每局时长（秒）：两种模式共用，默认 120，告示牌循环 90/120/180
execute unless score finder.limit board matches 90 unless score finder.limit board matches 120 unless score finder.limit board matches 180 run scoreboard players set finder.limit board 120

# 采蜜准备倒计时（秒）
execute unless score finder.prep board matches 1.. run scoreboard players set finder.prep board 5

# 重建采蜜蜂箱/蜂巢节点表（静态配置数据）
function minecraft:finder/collect/nodes/config
