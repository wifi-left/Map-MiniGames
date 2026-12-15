##
## 缩圈驱动：由 jumpice/second 每秒调用一次。
## 开局 180s 后开始缩圈，之后每 3s 缩一圈，共 22 步（51x51 -> 7x7）。
## jumpice.shrink 为当前步数，jumpice.shrink_time 为下一圈倒计时（秒）。
##
execute if score jumpice.shrink state matches 22.. run return fail

scoreboard players remove jumpice.shrink_time state 1
execute if score jumpice.shrink_time state matches 10 run title @a[team=jumpice] actionbar "\u00a7e10s 后开始缩圈！"
execute if score jumpice.shrink_time state matches 5 run title @a[team=jumpice] actionbar "\u00a7c5s 后开始缩圈！"
execute if score jumpice.shrink_time state matches 1.. run return fail

scoreboard players set jumpice.shrink_time state 3
scoreboard players add jumpice.shrink state 1
function minecraft:jumpice/shrink/main

execute as @a[team=jumpice] at @s run playsound block.glass.break player @s ~ ~ ~ 0.8 0.7

execute if score jumpice.shrink state matches 1 run title @a[team=jumpice] title "\u00a7c\u00a7l缩圈开始"
execute if score jumpice.shrink state matches 1 run title @a[team=jumpice] subtitle "\u00a7e冰块平台开始缩小！"
execute if score jumpice.shrink state matches 1 run tellraw @a[team=jumpice] ["\n\u00a7e\u00a7l事件\n\u00a7c冰块平台开始缩小！\n"]
execute if score jumpice.shrink state matches 22 run tellraw @a[team=jumpice] ["\n\u00a7e\u00a7l事件\n\u00a7c安全区已缩小到极限！\n"]
