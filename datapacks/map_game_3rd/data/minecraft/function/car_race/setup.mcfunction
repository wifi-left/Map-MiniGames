##
## 赛车（car_race）：默认配置（由 map_main/setup 与 reset 调用；只补默认值，不覆盖设置/进行中状态）
##
scoreboard players add car.state state 0

# ===== 可调设置（告示牌/调试可改；仅缺失时补默认值） =====
# 圈数设置：默认 3 圈，告示牌循环 1/2/3/5
execute unless score car.laps.limit board matches 1 unless score car.laps.limit board matches 2 unless score car.laps.limit board matches 3 unless score car.laps.limit board matches 5 run scoreboard players set car.laps.limit board 3
# 每局时长（秒）：默认 240，告示牌循环 180/240/300/360/420/480/540/600（3~10 分钟）
execute unless score car.time.limit board matches 180 unless score car.time.limit board matches 240 unless score car.time.limit board matches 300 unless score car.time.limit board matches 360 unless score car.time.limit board matches 420 unless score car.time.limit board matches 480 unless score car.time.limit board matches 540 unless score car.time.limit board matches 600 run scoreboard players set car.time.limit board 240
# 开场旁观准备时长（秒）：默认 5
execute unless score car.cfg.prep board matches 1.. run scoreboard players set car.cfg.prep board 5
# 倒计时时长（秒）：默认 5
execute unless score car.cfg.cd board matches 1.. run scoreboard players set car.cfg.cd board 5

# ===== 车辆运动配置（单位：速度=0.001 格/刻，加速度=0.001 格/刻²） =====
# 最高速度 700 -> HUD 约 50 km/h；加速度曲线：越接近上限越难加速
scoreboard players set car.cfg.max board 700
scoreboard players set car.cfg.acc board 88
scoreboard players set car.cfg.brake board 32
scoreboard players set car.cfg.rev board 400
execute unless score car.cfg.turn board matches 1.. run scoreboard players set car.cfg.turn board 6
# 高速时最小转向角度（速度越高转向越困难，满速降到该值）
execute unless score car.cfg.turn.min board matches 1.. run scoreboard players set car.cfg.turn.min board 3
scoreboard players set car.cfg.drag board 8
scoreboard players set car.cfg.hand board 100
# 超出当前速度上限（如离开加速带）时每 tick 回落到上限的幅度（约 4/tick -> 满溢出约 5 秒回落）
execute unless score car.cfg.overcap board matches 1.. run scoreboard players set car.cfg.overcap board 4

# ===== 机关倍率/加成配置 =====
execute unless score car.cfg.boost board matches 1.. run scoreboard players set car.cfg.boost board 100
execute unless score car.cfg.shield board matches 1.. run scoreboard players set car.cfg.shield board 160
execute unless score car.cfg.slow.trap board matches 1.. run scoreboard players set car.cfg.slow.trap board 60
execute unless score car.cfg.slow.bullet board matches 1.. run scoreboard players set car.cfg.slow.bullet board 40
execute unless score car.cfg.slow.smoke board matches 1.. run scoreboard players set car.cfg.slow.smoke board 80
execute unless score car.cfg.point.cd board matches 1.. run scoreboard players set car.cfg.point.cd board 300
execute unless score car.cfg.bullet.life board matches 1.. run scoreboard players set car.cfg.bullet.life board 100
execute unless score car.cfg.smoke.rad board matches 1.. run scoreboard players set car.cfg.smoke.rad board 8

# ===== 数学常量（计分板运算用） =====
scoreboard players set car.const.1000 board 1000
scoreboard players set car.const.100 board 100
scoreboard players set car.const.135 board 135
scoreboard players set car.const.150 board 150
scoreboard players set car.const.60 board 60
scoreboard players set car.const.50 board 50
scoreboard players set car.const.10 board 10
scoreboard players set car.const.2 board 2
scoreboard players set car.const.72 board 72
scoreboard players set car.const.3 board 3
scoreboard players set car.const.m1 board -1

# ===== 运行时共享板值：只确保存在，不覆盖进行中的值 =====
execute unless score car.time board matches 0.. run scoreboard players set car.time board 0
execute unless score car.elapsed board matches 0.. run scoreboard players set car.elapsed board 0
execute unless score car.prep board matches 0.. run scoreboard players set car.prep board 0
execute unless score car.cd board matches 0.. run scoreboard players set car.cd board 0
execute unless score car.finish.count board matches 0.. run scoreboard players set car.finish.count board 0
execute unless score car.pcount board matches 0.. run scoreboard players set car.pcount board 0
execute unless score car.active board matches 0.. run scoreboard players set car.active board 0
execute unless score car.unfinished board matches 0.. run scoreboard players set car.unfinished board 0
execute unless score car.race.players board matches 0.. run scoreboard players set car.race.players board 0
execute unless score car.rank.total board matches 0.. run scoreboard players set car.rank.total board 0
execute unless score car.rank.idx board matches 0.. run scoreboard players set car.rank.idx board 0
execute unless score car.rank.max board matches -1.. run scoreboard players set car.rank.max board -1
execute unless score car.tmp.next board matches 0.. run scoreboard players set car.tmp.next board 0
execute unless score car.tmp.tie board matches 0.. run scoreboard players set car.tmp.tie board 0
execute unless score car.setting.tmp board matches 0.. run scoreboard players set car.setting.tmp board 0
execute unless score car.dbg.ok board matches 0.. run scoreboard players set car.dbg.ok board 0
