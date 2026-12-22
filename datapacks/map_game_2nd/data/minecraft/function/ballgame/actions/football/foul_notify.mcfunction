# 黄牌犯规：先传回己方半场并给缓慢 127 3s，避免在边界连续碰球刷牌（执行者为犯规玩家）
execute if entity @s[tag=ball.teama] run tp @s 783 -58 -160 180 0
execute if entity @s[tag=ball.teamb] run tp @s 783 -58 -191 0 0
effect give @s slowness 3 127 true
tellraw @a[team=ballgame] ["\u00a7e\u00a7l[黄牌] ",{"selector":"@s"},"\u00a7e 在对方踢球时机碰球犯规，开球状态已恢复！"]
title @s title ["\u00a7e黄牌"]
title @s subtitle ["\u00a7c对方开球时碰球犯规"]
title @a[team=ballgame] actionbar ["\u00a7e黄牌！ ",{"selector":"@s"},"\u00a7e 犯规，重新开球并恢复倒计时"]
execute at @s run playsound entity.villager.no player @s ~ ~ ~ 1 1 1
