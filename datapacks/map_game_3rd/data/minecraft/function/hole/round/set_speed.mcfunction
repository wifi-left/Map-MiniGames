##
## 洞洞墙：按轮次计算速度（单位：0.01 格/秒）
## speed = min(speed0 + (round - 1) * speed_step, speed_max)
##
scoreboard players operation hole.tmp.sp temp = hole.round board
scoreboard players remove hole.tmp.sp temp 1
scoreboard players operation hole.tmp.sp temp *= hole.cfg.speed_step board
scoreboard players operation hole.tmp.sp temp += hole.cfg.speed0 board
execute if score hole.tmp.sp temp > hole.cfg.speed_max board run scoreboard players operation hole.tmp.sp temp = hole.cfg.speed_max board
scoreboard players operation hole.speed board = hole.tmp.sp temp
