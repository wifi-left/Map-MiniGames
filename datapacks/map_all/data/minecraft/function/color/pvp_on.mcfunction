##
## 时间减少预算用完（color.tre=0）后，再等 color.pvp.after 轮（默认 3）开启 PvP。
## 由 step/onetotwo 每回合检查，只触发一次。
##
team modify play.color friendlyFire true
scoreboard players set color.pvp.on state 1

title @a[team=play.color] title "\u00a7c\u00a7lPVP 已开启"
title @a[team=play.color] subtitle "\u00a7e小心被其他玩家推下去！"
tellraw @a[team=play.color] ["\n\u00a7e\u00a7l事件\n\u00a7c倒计时已缩到极限，第 ",{"score":{"objective":"tick","name":"color.round"},"color":"gold"},"\u00a7c 轮起 PVP 开启！\n\u00a7e可以攻击其他玩家了。\n"]
execute as @a[team=play.color] at @s run playsound entity.ender_dragon.growl player @s ~ ~ ~ 1 1.2
