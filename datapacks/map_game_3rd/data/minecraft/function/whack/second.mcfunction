##
## 打地鼠：每秒逻辑（由 map_main/seconds/4 在 whack.state 1.. 时调用）
##
execute unless score whack.state state matches 1..100 run return 0

# 全场抗性提升 25：保护玩家不意外死亡；每秒刷新隐身效果
execute if score whack.state state matches 2..99 run effect give @a[team=whack] minecraft:resistance 2 25 true
execute if score whack.state state matches 2..99 run effect give @a[team=whack] minecraft:invisibility 2 0 true

# 状态 1：场地加载中
execute if score whack.state state matches 1 run title @a[team=whack] actionbar {"color":"gray","text":"场地加载中……"}

# 状态 2：准备倒计时
execute if score whack.state state matches 2 run scoreboard players remove whack.phase board 1
execute if score whack.state state matches 2 if score whack.phase board matches ..0 run return run function minecraft:whack/resetover
execute if score whack.state state matches 2 if score whack.phase board matches 1.. run title @a[team=whack] actionbar [{"text":"准备中 ","color":"yellow"},{"score":{"name":"whack.phase","objective":"board"},"color":"red"},{"text":" 秒后开始","color":"gray"}]

# 状态 3：对局倒计时、生成间隔加速、HUD 与旁观提示
execute if score whack.state state matches 3 run scoreboard players remove whack.time board 1
execute if score whack.state state matches 3 if score whack.time board matches ..0 run return run function minecraft:whack/over/over
execute if score whack.state state matches 3 run scoreboard players add whack.elapsed board 1

# 生成间隔随对局时间线性缩短（向上取整，使最后一秒可达 hi1/lo1）：
execute if score whack.state state matches 3 run scoreboard players operation whack.t.c temp = whack.limit board
execute if score whack.state state matches 3 run scoreboard players remove whack.t.c temp 1
# hi = hi0 - ceil((hi0-hi1)*elapsed/limit)；lo = lo0 - ceil((lo0-lo1)*elapsed/limit)
execute if score whack.state state matches 3 run scoreboard players operation whack.t.a temp = whack.cfg.spawn_hi0 board
execute if score whack.state state matches 3 run scoreboard players operation whack.t.a temp -= whack.cfg.spawn_hi1 board
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp = whack.elapsed board
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp *= whack.t.a temp
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp += whack.t.c temp
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp /= whack.limit board
execute if score whack.state state matches 3 run scoreboard players operation whack.spawn.hi board = whack.cfg.spawn_hi0 board
execute if score whack.state state matches 3 run scoreboard players operation whack.spawn.hi board -= whack.t.b temp

execute if score whack.state state matches 3 run scoreboard players operation whack.t.a temp = whack.cfg.spawn_lo0 board
execute if score whack.state state matches 3 run scoreboard players operation whack.t.a temp -= whack.cfg.spawn_lo1 board
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp = whack.elapsed board
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp *= whack.t.a temp
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp += whack.t.c temp
execute if score whack.state state matches 3 run scoreboard players operation whack.t.b temp /= whack.limit board
execute if score whack.state state matches 3 run scoreboard players operation whack.spawn.lo board = whack.cfg.spawn_lo0 board
execute if score whack.state state matches 3 run scoreboard players operation whack.spawn.lo board -= whack.t.b temp

execute if score whack.state state matches 3 run scoreboard players operation whack.spawn.span board = whack.spawn.hi board
execute if score whack.state state matches 3 run scoreboard players operation whack.spawn.span board -= whack.spawn.lo board

# 每 15 秒（whack.cfg.rank_interval）公告当前前 3 名排行榜
execute if score whack.state state matches 3 run scoreboard players remove whack.rank.timer board 1
execute if score whack.state state matches 3 if score whack.rank.timer board matches ..0 run function minecraft:whack/show_rank

execute if score whack.state state matches 3 as @a[team=whack,scores={whack.cd=0..},gamemode=adventure] run function minecraft:whack/hud
execute if score whack.state state matches 3 as @a[team=whack,gamemode=spectator] run title @s actionbar {"color":"gray","text":"对局进行中 · 旁观中"}

# 状态 100：结算展示
execute if score whack.state state matches 100 run title @a[team=whack] actionbar {"color":"gray","text":"最终排名展示中……"}
