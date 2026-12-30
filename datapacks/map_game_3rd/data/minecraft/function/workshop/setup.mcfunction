##
## 工坊大师：共享配置数据（由 map_main/setup 每次 reload 调用）
## 初始值集中在此维护；只补默认值，避免 /reload 覆盖进行中的对局或手动配置。
##
scoreboard players add workshop.state state 0

# 每波时长（秒，默认 120；告示牌循环 60/90/120/180/240/300/360/420/480/540/600，管理员也可用 workshop/set_time 直接设置正整数）
execute unless score workshop.limit board matches 1.. run scoreboard players set workshop.limit board 120

# 阶段时长（tick）：开局准备 5 秒、波次间过渡 5 秒、结算展示 5 秒
execute unless score workshop.cfg.prep_ticks board matches 1.. run scoreboard players set workshop.cfg.prep_ticks board 100
execute unless score workshop.cfg.transition_ticks board matches 1.. run scoreboard players set workshop.cfg.transition_ticks board 100
execute unless score workshop.cfg.over_ticks board matches 1.. run scoreboard players set workshop.cfg.over_ticks board 100
execute unless score workshop.cfg.max_players board matches 1.. run scoreboard players set workshop.cfg.max_players board 16
execute unless score workshop.cfg.sample_per_tier board matches 1.. run scoreboard players set workshop.cfg.sample_per_tier board 10
# Bingo 模式开关（0=关闭，1=开启；仅空闲可经告示牌切换）
execute unless score workshop.cfg.bingo board matches 0..1 run scoreboard players set workshop.cfg.bingo board 0
# 组队人数档（1=不组队，2/3/4=每队人数上限，0=auto 按 ceil(人数/16)）
execute unless score workshop.cfg.team_size board matches 0..4 run scoreboard players set workshop.cfg.team_size board 1
# 本场运行时实际每队人数上限（开局计算；>1 时启用共用工坊与队伍共享进度）
execute unless score workshop.team.cap board matches 1.. run scoreboard players set workshop.team.cap board 1

# 订单库（数据驱动）：base_orders 为基础清单，orders 为当前场次共享序列
function workshop/config/orders
execute unless data storage workshop:data orders run data modify storage workshop:data orders set value []
execute unless score workshop.order.count board matches 1.. run scoreboard players set workshop.order.count board 30

# 运行时共享板值：只确保存在，不覆盖进行中的状态
execute unless score workshop.alloc board matches 1.. run scoreboard players set workshop.alloc board 1
execute unless score workshop.qhead board matches 1.. run scoreboard players set workshop.qhead board 1
execute unless score workshop.qtail board matches 0.. run scoreboard players set workshop.qtail board 0
execute unless score workshop.assign.slot board matches 0.. run scoreboard players set workshop.assign.slot board 0
execute unless score workshop.phase board matches 0.. run scoreboard players set workshop.phase board 0
execute unless score workshop.time board matches 0.. run scoreboard players set workshop.time board 0
execute unless score workshop.elapsed board matches 0.. run scoreboard players set workshop.elapsed board 0
execute unless score workshop.wave board matches 0.. run scoreboard players set workshop.wave board 0
execute unless score workshop.hud.sec board matches 0.. run scoreboard players set workshop.hud.sec board 0
execute unless score workshop.hud.raw board matches 0.. run scoreboard players set workshop.hud.raw board 0
execute unless score workshop.setting.valid board matches 0.. run scoreboard players set workshop.setting.valid board 0
