##
## 阳光守卫战：地雷自身消失（不给予进攻方摧毁奖励；执行者 = 装置 marker @s）
##
execute at @s run kill @e[type=item_display,tag=sunward.device.disp,distance=..3]
execute at @s run kill @e[type=text_display,tag=sunward.device.txt,distance=..3]
kill @s
