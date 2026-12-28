##
## 激流回旋：超过 3 人完赛（至少 4 人）收尾——剩余时间缩短为 30 秒（已更短则不处理）
##
execute if score riptide.time board matches ..30 run return 0
scoreboard players set riptide.time board 30
tellraw @a[team=riptide] ["§e已有超过 3 名玩家完赛（至少 4 人），剩余时间缩短为§c30s§e。"]
execute as @a[team=riptide] at @s run playsound ui.button.click player @s ~ ~ ~ 1 2 1
