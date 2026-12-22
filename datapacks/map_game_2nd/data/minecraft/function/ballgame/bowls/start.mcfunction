# 室内滚球：初始化对局（由 ballgame/start 在 type=2 时调用）
function minecraft:ballgame/bowls/cleanup/all
function minecraft:ballgame/bowls/target/spawn_marker
scoreboard players set bowl.next_pid board 0
scoreboard players set bowl.c20 board 20
scoreboard players set bowl.pending board 0
scoreboard players set bowl.round board 0
scoreboard players set bowl.pass board 0
scoreboard players set bowl.turn board 0
scoreboard players set bowl.total board 0
execute in overworld run forceload add 665 -238 701 -155
# 把当前冒险模式玩家登记为参赛者并分配编号
execute as @a[team=ballgame,gamemode=adventure] run function minecraft:ballgame/bowls/team/assign
# 准度赛默认按编号顺序出场，准度赛结束后再按距离重排
execute as @a[tag=bowl.inplay] run scoreboard players operation @s bowl.order = @s bowl.pid
scoreboard players set bowl.total board 0
execute as @a[tag=bowl.inplay] run scoreboard players add bowl.total board 1
# 全员先到观察区旁观
execute as @a[tag=bowl.player] run function minecraft:ballgame/bowls/player/to_spectator
# 规则提示
tellraw @a[team=ballgame] ["\n\u00a76\u00a7l室内滚球\n\u00a7a目标：用矛击打自己的硫方怪球，让它尽量靠近场上的目标球。\n\u00a7e流程：开局准度赛决定顺序 → 3 轮，每轮每人 2 球（先全部人打第 1 球，再全部人打第 2 球）→ 每轮距目标球最近者得 1 分。\n\u00a7d快捷栏 1-9 提供不同材质与附魔的矛（击退 / 锋利 / 突进），可自由切换使用。\n\u00a7d每击球限时 30 秒；球离开黄色羊毛即视为击出；只可在黄色羊毛区域活动。\n"]
title @a[team=ballgame] title ["\u00a76室内滚球"]
title @a[team=ballgame] subtitle ["\u00a7e准度赛即将开始"]
scoreboard players set bowl.phase board 1
scoreboard players set bowl.timer board 100
scoreboard players set ballgame.state state 1
