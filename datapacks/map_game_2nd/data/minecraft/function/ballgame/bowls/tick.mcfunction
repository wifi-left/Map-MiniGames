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
