##
## 赛车：收尾阶段——剩余时间缩短为 30 秒（已更短则不处理）
##
execute if score car.time board matches ..30 run return 0
scoreboard players set car.time board 30
tellraw @a[team=car.play] ["§e比赛进入收尾阶段，剩余时间缩短为§c30s§e。"]
execute as @a[team=car.play] at @s run playsound ui.button.click player @s ~ ~ ~ 1 2 1
