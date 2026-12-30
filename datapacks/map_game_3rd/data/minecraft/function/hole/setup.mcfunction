##
## 洞洞墙（hole）：默认配置（由 map_main/setup 每次 /reload 调用；只补默认值，不覆盖设置/进行中状态）
## 说明：仅使用公共 state / board / number / temp，不新增任何计分项
##  - state：hole.state 存游戏状态
##  - board：假名 holder 存配置、运行时值、35 个墙格实心标记（hole.wc.<1..35>）
##  - number：对局中玩家名 holder 暂存保护剩余刻（0..30）；结算前改写为剩余生命（0..3）用于排名
##
scoreboard players add hole.state state 0

# ===== 可调配置（只补缺失，不覆盖已有设置/进行中状态） =====
# 总时限（秒），默认 180（兜底）
execute unless score hole.limit board matches 1.. run scoreboard players set hole.limit board 180
# 开局准备倒计时（秒），默认 5
execute unless score hole.cfg.prep_seconds board matches 1.. run scoreboard players set hole.cfg.prep_seconds board 5
# 最少开始人数，默认 2（不设人数上限）
execute unless score hole.cfg.min_players board matches 1.. run scoreboard players set hole.cfg.min_players board 2
# 保护刻数，默认 30（1.5 秒）
execute unless score hole.cfg.protect_ticks board matches 1.. run scoreboard players set hole.cfg.protect_ticks board 30
# 墙速（单位：0.01 格/秒）：初始 300（3.0 格/秒），每轮 +50（0.5 格/秒），上限 1200（12.0 格/秒）
# 注意：速度需保持在 120..1200 且为 5 的倍数（墙体移动按这 217 档速度枚举展开）
execute unless score hole.cfg.speed0 board matches 1.. run scoreboard players set hole.cfg.speed0 board 300
# 旧默认迁移：初始 120/250 →300（3.0）；每轮 15→50（0.5）；上限 300/800/900→1200（12.0）
execute if score hole.cfg.speed0 board matches 120 run scoreboard players set hole.cfg.speed0 board 300
execute if score hole.cfg.speed0 board matches 250 run scoreboard players set hole.cfg.speed0 board 300
execute unless score hole.cfg.speed_step board matches 1.. run scoreboard players set hole.cfg.speed_step board 50
execute if score hole.cfg.speed_step board matches 15 run scoreboard players set hole.cfg.speed_step board 50
execute unless score hole.cfg.speed_max board matches 1.. run scoreboard players set hole.cfg.speed_max board 1200
execute if score hole.cfg.speed_max board matches 300 run scoreboard players set hole.cfg.speed_max board 1200
execute if score hole.cfg.speed_max board matches 800 run scoreboard players set hole.cfg.speed_max board 1200
execute if score hole.cfg.speed_max board matches 900 run scoreboard players set hole.cfg.speed_max board 1200

# ===== 固定坐标常量（1/400 格单位：z*400） =====
execute unless score hole.cfg.wall_start board matches 0.. run scoreboard players set hole.cfg.wall_start board 100800
execute unless score hole.cfg.wall_end board matches 0.. run scoreboard players set hole.cfg.wall_end board 114000
# 旧默认 z=283（113200）迁移为 z=285（114000）
execute if score hole.cfg.wall_end board matches 113200 run scoreboard players set hole.cfg.wall_end board 114000

# ===== 运行时共享值：只确保存在，不覆盖进行中的值 =====
execute unless score hole.phase tick matches 0.. run scoreboard players set hole.phase tick 0
execute unless score hole.time tick matches 0.. run scoreboard players set hole.time tick 0
execute unless score hole.elapsed tick matches 0.. run scoreboard players set hole.elapsed tick 0
execute unless score hole.round board matches 0.. run scoreboard players set hole.round board 0
execute unless score hole.alive board matches 0.. run scoreboard players set hole.alive board 0
execute unless score hole.pcount board matches 0.. run scoreboard players set hole.pcount board 0
execute unless score hole.wall.z board matches 0.. run scoreboard players set hole.wall.z board 100800
execute unless score hole.wall.dz board matches 0.. run scoreboard players set hole.wall.dz board 0
execute unless score hole.speed board matches 0.. run scoreboard players set hole.speed board 250
execute unless score hole.wall.shape board matches 0.. run scoreboard players set hole.wall.shape board 0
execute unless score hole.wall.color board matches 0.. run scoreboard players set hole.wall.color board 1
execute unless score hole.temp.active board matches 0.. run scoreboard players set hole.temp.active board 0
execute unless score hole.pvp.on board matches 0.. run scoreboard players set hole.pvp.on board 0
execute unless score hole.temp.left board matches 0.. run scoreboard players set hole.temp.left board 0
execute unless score hole.temp.prev board matches 0.. run scoreboard players set hole.temp.prev board 0
execute unless score hole.temp.secs board matches 0.. run scoreboard players set hole.temp.secs board 0
execute unless score hole.wall.last board matches 0.. run scoreboard players set hole.wall.last board 0
execute unless score hole.rank.max board matches 0.. run scoreboard players set hole.rank.max board 0
execute unless score hole.rank.tmp board matches 0.. run scoreboard players set hole.rank.tmp board 0
execute unless score hole.set.lives board matches 0.. run scoreboard players set hole.set.lives board 0
execute unless score hole.set.speed board matches 0.. run scoreboard players set hole.set.speed board 0
execute unless score hole.set.shape board matches 0.. run scoreboard players set hole.set.shape board 0

# HUD 速度文本（storage 字符串；round/begin -> speed/apply 时刷新）
execute unless data storage minecraft:hole hud.speed run data modify storage minecraft:hole hud.speed set value "2.5"
