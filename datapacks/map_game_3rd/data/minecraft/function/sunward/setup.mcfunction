##
## 阳光守卫战（sunward）：默认配置（由 map_main/setup 每次 /reload 调用；只补默认值，不覆盖设置/进行中状态）
##
scoreboard players add sunward.state state 0

# ===== 可调设置（告示牌/调试可改；仅缺失时补默认值） =====
# 每轮战斗时长（秒）：默认 240（4 分钟），设置牌循环 180/240/300/360/420/480
execute unless score sunward.limit board matches 180 unless score sunward.limit board matches 240 unless score sunward.limit board matches 300 unless score sunward.limit board matches 360 unless score sunward.limit board matches 420 unless score sunward.limit board matches 480 run scoreboard players set sunward.limit board 240
# 基地核心血量：默认 30，设置牌循环 20/30/40/50/60/70/80
execute unless score sunward.basehp board matches 20 unless score sunward.basehp board matches 30 unless score sunward.basehp board matches 40 unless score sunward.basehp board matches 50 unless score sunward.basehp board matches 60 unless score sunward.basehp board matches 70 unless score sunward.basehp board matches 80 run scoreboard players set sunward.basehp board 30
# 每轮初始资源（阳光/腐化，双方共用）：默认 50，设置牌循环 25/50/75/100/125/150
execute unless score sunward.cfg.start board matches 25 unless score sunward.cfg.start board matches 50 unless score sunward.cfg.start board matches 75 unless score sunward.cfg.start board matches 100 unless score sunward.cfg.start board matches 125 unless score sunward.cfg.start board matches 150 run scoreboard players set sunward.cfg.start board 50
# 被动收入（双方均为 +N/秒）：默认 5，设置牌循环 5/10/15/20/25/30
execute unless score sunward.cfg.income board matches 5 unless score sunward.cfg.income board matches 10 unless score sunward.cfg.income board matches 15 unless score sunward.cfg.income board matches 20 unless score sunward.cfg.income board matches 25 unless score sunward.cfg.income board matches 30 run scoreboard players set sunward.cfg.income board 5
# 每轮准备阶段时长（秒）：默认 15，设置牌循环 5/10/15/20/30
execute unless score sunward.cfg.prep board matches 5 unless score sunward.cfg.prep board matches 10 unless score sunward.cfg.prep board matches 15 unless score sunward.cfg.prep board matches 20 unless score sunward.cfg.prep board matches 30 run scoreboard players set sunward.cfg.prep board 15
# 同屏怪物上限（含小僵尸/Boss）：默认 40，设置牌循环 40/60/80/100/120
execute unless score sunward.cfg.maxzombies board matches 40 unless score sunward.cfg.maxzombies board matches 60 unless score sunward.cfg.maxzombies board matches 80 unless score sunward.cfg.maxzombies board matches 100 unless score sunward.cfg.maxzombies board matches 120 run scoreboard players set sunward.cfg.maxzombies board 40
# 进攻方对装置累计伤害余数（用于每 10 伤害 +5 腐化）
scoreboard players add sunward.atk.devacc board 0
# 防守方伤害转化阳光累计值（每 5 点伤害 +1 阳光）
scoreboard players add sunward.def.acc board 0

# ===== 数学常量（供计分板运算使用） =====
scoreboard players set sunward.c.2 board 2
scoreboard players set sunward.c.3 board 3
scoreboard players set sunward.c.4 board 4
scoreboard players set sunward.c.5 board 5
scoreboard players set sunward.c.7 board 7
scoreboard players set sunward.c.9 board 9
scoreboard players set sunward.c.10 board 10
scoreboard players set sunward.c.15 board 15
scoreboard players set sunward.c.100 board 100
scoreboard players set sunward.neg1 board -1

# ===== 装置配置 =====
# 造价（阳光）
scoreboard players set sunward.dcfg.cost.1 board 50
scoreboard players set sunward.dcfg.cost.2 board 75
scoreboard players set sunward.dcfg.cost.3 board 75
scoreboard players set sunward.dcfg.cost.4 board 50
scoreboard players set sunward.dcfg.cost.5 board 150
scoreboard players set sunward.dcfg.cost.6 board 100
scoreboard players set sunward.dcfg.cost.7 board 125
scoreboard players set sunward.dcfg.cost.8 board 125
scoreboard players set sunward.dcfg.cost.9 board 90
scoreboard players set sunward.dcfg.cost.10 board 100
scoreboard players set sunward.dcfg.cost.11 board 85
scoreboard players set sunward.dcfg.cost.12 board 130
scoreboard players set sunward.dcfg.cost.13 board 100
scoreboard players set sunward.dcfg.cost.14 board 130
scoreboard players set sunward.dcfg.cost.15 board 150
scoreboard players set sunward.dcfg.cost.16 board 140
scoreboard players set sunward.dcfg.cost.17 board 260
scoreboard players set sunward.dcfg.cost.18 board 320
# 初始生命
scoreboard players set sunward.dcfg.hp.1 board 22
scoreboard players set sunward.dcfg.hp.2 board 33
scoreboard players set sunward.dcfg.hp.3 board 28
scoreboard players set sunward.dcfg.hp.4 board 115
scoreboard players set sunward.dcfg.hp.5 board 1
scoreboard players set sunward.dcfg.hp.6 board 28
scoreboard players set sunward.dcfg.hp.7 board 28
scoreboard players set sunward.dcfg.hp.8 board 28
scoreboard players set sunward.dcfg.hp.9 board 33
scoreboard players set sunward.dcfg.hp.10 board 28
scoreboard players set sunward.dcfg.hp.11 board 28
scoreboard players set sunward.dcfg.hp.12 board 28
scoreboard players set sunward.dcfg.hp.13 board 33
scoreboard players set sunward.dcfg.hp.14 board 33
scoreboard players set sunward.dcfg.hp.15 board 28
scoreboard players set sunward.dcfg.hp.16 board 33
scoreboard players set sunward.dcfg.hp.17 board 132
scoreboard players set sunward.dcfg.hp.18 board 110
# 基础效果数值（1 产能/5秒 2 单体伤害 3 寒冰伤害 4 屏障无 5 地雷伤害 6 修复治疗 7 穿透伤害 8 溅射伤害）
scoreboard players set sunward.dcfg.dmg.1 board 11
scoreboard players set sunward.dcfg.dmg.2 board 3
scoreboard players set sunward.dcfg.dmg.3 board 1
scoreboard players set sunward.dcfg.dmg.4 board 0
scoreboard players set sunward.dcfg.dmg.5 board 45
scoreboard players set sunward.dcfg.dmg.6 board 2
scoreboard players set sunward.dcfg.dmg.7 board 5
scoreboard players set sunward.dcfg.dmg.8 board 4
scoreboard players set sunward.dcfg.dmg.9 board 25
scoreboard players set sunward.dcfg.dmg.10 board 2
scoreboard players set sunward.dcfg.dmg.11 board 3
scoreboard players set sunward.dcfg.dmg.12 board 6
scoreboard players set sunward.dcfg.dmg.13 board 1
scoreboard players set sunward.dcfg.dmg.14 board 15
scoreboard players set sunward.dcfg.dmg.15 board 83
scoreboard players set sunward.dcfg.dmg.16 board 2
scoreboard players set sunward.dcfg.dmg.17 board 35
scoreboard players set sunward.dcfg.dmg.18 board 25
# 效果间隔（tick）
scoreboard players set sunward.dcfg.int.1 board 100
scoreboard players set sunward.dcfg.int.2 board 14
scoreboard players set sunward.dcfg.int.3 board 36
scoreboard players set sunward.dcfg.int.4 board 0
scoreboard players set sunward.dcfg.int.5 board 0
scoreboard players set sunward.dcfg.int.6 board 54
scoreboard players set sunward.dcfg.int.7 board 45
scoreboard players set sunward.dcfg.int.8 board 27
scoreboard players set sunward.dcfg.int.9 board 36
scoreboard players set sunward.dcfg.int.10 board 90
scoreboard players set sunward.dcfg.int.11 board 27
scoreboard players set sunward.dcfg.int.12 board 41
scoreboard players set sunward.dcfg.int.13 board 18
scoreboard players set sunward.dcfg.int.14 board 0
scoreboard players set sunward.dcfg.int.15 board 200
scoreboard players set sunward.dcfg.int.16 board 54
scoreboard players set sunward.dcfg.int.17 board 72
scoreboard players set sunward.dcfg.int.18 board 108

# ===== 僵尸配置 =====
# 召唤费用（腐化能量）
scoreboard players set sunward.zcfg.cost.1 board 13
scoreboard players set sunward.zcfg.cost.2 board 17
scoreboard players set sunward.zcfg.cost.3 board 30
scoreboard players set sunward.zcfg.cost.4 board 51
scoreboard players set sunward.zcfg.cost.5 board 26
scoreboard players set sunward.zcfg.cost.6 board 34
scoreboard players set sunward.zcfg.cost.7 board 26
scoreboard players set sunward.zcfg.cost.8 board 30
scoreboard players set sunward.zcfg.cost.9 board 0
scoreboard players set sunward.zcfg.cost.10 board 120
scoreboard players set sunward.zcfg.cost.11 board 280
scoreboard players set sunward.zcfg.cost.12 board 43
scoreboard players set sunward.zcfg.cost.13 board 47
scoreboard players set sunward.zcfg.cost.14 board 39
scoreboard players set sunward.zcfg.cost.15 board 51
scoreboard players set sunward.zcfg.cost.16 board 73
scoreboard players set sunward.zcfg.cost.17 board 77
scoreboard players set sunward.zcfg.cost.18 board 85
scoreboard players set sunward.zcfg.cost.19 board 90
scoreboard players set sunward.zcfg.cost.20 board 180
scoreboard players set sunward.zcfg.cost.21 board 420
# 生命
scoreboard players set sunward.zcfg.hp.1 board 33
scoreboard players set sunward.zcfg.hp.2 board 19
scoreboard players set sunward.zcfg.hp.3 board 93
scoreboard players set sunward.zcfg.hp.4 board 22
scoreboard players set sunward.zcfg.hp.5 board 27
scoreboard players set sunward.zcfg.hp.6 board 37
scoreboard players set sunward.zcfg.hp.7 board 51
scoreboard players set sunward.zcfg.hp.8 board 43
scoreboard players set sunward.zcfg.hp.9 board 10
scoreboard players set sunward.zcfg.hp.10 board 200
scoreboard players set sunward.zcfg.hp.11 board 500
scoreboard players set sunward.zcfg.hp.12 board 33
scoreboard players set sunward.zcfg.hp.13 board 43
scoreboard players set sunward.zcfg.hp.14 board 37
scoreboard players set sunward.zcfg.hp.15 board 22
scoreboard players set sunward.zcfg.hp.16 board 96
scoreboard players set sunward.zcfg.hp.17 board 84
scoreboard players set sunward.zcfg.hp.18 board 108
scoreboard players set sunward.zcfg.hp.19 board 119
scoreboard players set sunward.zcfg.hp.20 board 350
scoreboard players set sunward.zcfg.hp.21 board 800
# 速度（每 tick 千分之一格：50 = 1.0 格/秒，80 = 1.6 格/秒，35 = 0.7 格/秒 ...）
scoreboard players set sunward.zcfg.spd.1 board 150
scoreboard players set sunward.zcfg.spd.2 board 240
scoreboard players set sunward.zcfg.spd.3 board 100
scoreboard players set sunward.zcfg.spd.4 board 160
scoreboard players set sunward.zcfg.spd.5 board 120
scoreboard players set sunward.zcfg.spd.6 board 120
scoreboard players set sunward.zcfg.spd.7 board 120
scoreboard players set sunward.zcfg.spd.8 board 150
scoreboard players set sunward.zcfg.spd.9 board 180
scoreboard players set sunward.zcfg.spd.10 board 120
scoreboard players set sunward.zcfg.spd.11 board 90
scoreboard players set sunward.zcfg.spd.12 board 140
scoreboard players set sunward.zcfg.spd.13 board 110
scoreboard players set sunward.zcfg.spd.14 board 130
scoreboard players set sunward.zcfg.spd.15 board 280
scoreboard players set sunward.zcfg.spd.16 board 120
scoreboard players set sunward.zcfg.spd.17 board 110
scoreboard players set sunward.zcfg.spd.18 board 100
scoreboard players set sunward.zcfg.spd.19 board 100
scoreboard players set sunward.zcfg.spd.20 board 90
scoreboard players set sunward.zcfg.spd.21 board 70
# 对装置/核心伤害（每秒；自爆为爆炸伤害）
scoreboard players set sunward.zcfg.dmg.1 board 6
scoreboard players set sunward.zcfg.dmg.2 board 5
scoreboard players set sunward.zcfg.dmg.3 board 7
scoreboard players set sunward.zcfg.dmg.4 board 19
scoreboard players set sunward.zcfg.dmg.5 board 6
scoreboard players set sunward.zcfg.dmg.6 board 5
scoreboard players set sunward.zcfg.dmg.7 board 6
scoreboard players set sunward.zcfg.dmg.8 board 6
scoreboard players set sunward.zcfg.dmg.9 board 5
scoreboard players set sunward.zcfg.dmg.10 board 9
scoreboard players set sunward.zcfg.dmg.11 board 15
scoreboard players set sunward.zcfg.dmg.12 board 6
scoreboard players set sunward.zcfg.dmg.13 board 5
scoreboard players set sunward.zcfg.dmg.14 board 6
scoreboard players set sunward.zcfg.dmg.15 board 9
scoreboard players set sunward.zcfg.dmg.16 board 7
scoreboard players set sunward.zcfg.dmg.17 board 7
scoreboard players set sunward.zcfg.dmg.18 board 6
scoreboard players set sunward.zcfg.dmg.19 board 7
scoreboard players set sunward.zcfg.dmg.20 board 12
scoreboard players set sunward.zcfg.dmg.21 board 20

# ===== HUD 血条（核心血量） =====
bossbar remove minecraft:sunward
bossbar add minecraft:sunward "阳光守卫战"
bossbar set minecraft:sunward color green
bossbar set minecraft:sunward style notched_10
bossbar set minecraft:sunward max 30
bossbar set minecraft:sunward value 30
