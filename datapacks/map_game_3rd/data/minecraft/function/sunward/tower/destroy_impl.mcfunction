##
## 阳光守卫战：装置被僵尸摧毁（执行者 = 装置 marker @s 在装置处）
## - 清理展示实体与逻辑载体
## - 进攻方（当前进攻方共享资源）获得 +10 腐化能量（摧毁装置奖励）
##
execute at @s run kill @e[type=item_display,tag=sunward.device.disp,distance=..3]
execute at @s run kill @e[type=text_display,tag=sunward.device.txt,distance=..3]
execute at @s run particle minecraft:explosion ~ ~0.8 ~ 0.3 0.3 0.3 0.05 8 normal
execute at @s run playsound entity.generic.explode player @a[team=sunward] ~ ~ ~ 1 1 0
scoreboard players add sunward.corrupt state 10
kill @s
