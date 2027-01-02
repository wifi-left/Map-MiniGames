# 中途参赛者全部离场（含派对跳过被移入 play.total）：按意外结束清理（移除 forceload、实体与残留状态）并返回结束流程
execute unless entity @a[team=ballgame,scores={bowl.score=-2147483648..}] run return run function minecraft:ballgame/bowls/over/all

# 当前击球玩家已离场（标签已清理）：立即按超时跳过本次击球
execute if score bowl.phase board matches 2 unless entity @a[team=ballgame,tag=bowl.current] run function minecraft:ballgame/bowls/accuracy/timeout
execute if score bowl.phase board matches 4 unless entity @a[team=ballgame,tag=bowl.current] run function minecraft:ballgame/bowls/round/timeout

# 室内滚球：每 tick 状态机
execute if score bowl.phase board matches 1..6 run scoreboard players remove bowl.timer board 1

# 1. 开局倒计时结束，进入准度赛
execute if score bowl.phase board matches 1 if score bowl.timer board matches ..0 run function minecraft:ballgame/bowls/phase/start_accuracy

# 2. 当前击球玩家禁区检查
execute if score bowl.phase board matches 2..5 as @a[team=ballgame,tag=bowl.current,gamemode=adventure] at @s run function minecraft:ballgame/bowls/player/zone_check

# 3. 球离开黄色羊毛 -> 判定击出
execute if score bowl.phase board matches 2 as @e[type=sulfur_cube,tag=bowl.ball,tag=bowl.ball.await] at @s unless block ~ ~-1 ~ yellow_wool run function minecraft:ballgame/bowls/ball/launched
execute if score bowl.phase board matches 4 as @e[type=sulfur_cube,tag=bowl.ball,tag=bowl.ball.await] at @s unless block ~ ~-1 ~ yellow_wool run function minecraft:ballgame/bowls/ball/launched

# 4. 瞄准超时
execute if score bowl.phase board matches 2 if score bowl.timer board matches ..0 run function minecraft:ballgame/bowls/accuracy/timeout
execute if score bowl.phase board matches 4 if score bowl.timer board matches ..0 run function minecraft:ballgame/bowls/round/timeout

# 5. 滚动阶段判定
execute if score bowl.phase board matches 3 run function minecraft:ballgame/bowls/accuracy/roll_tick
execute if score bowl.phase board matches 5 run function minecraft:ballgame/bowls/round/roll_tick

# 6. 过渡倒计时结束
execute if score bowl.phase board matches 6 if score bowl.timer board matches ..0 run function minecraft:ballgame/bowls/phase/transition_end
