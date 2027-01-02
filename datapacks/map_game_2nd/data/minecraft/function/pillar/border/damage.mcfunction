# 每秒对边界外存活玩家造成 2 点（1 颗心）outside_border 伤害
# 由 pillar/step/wait_time 每秒计时调用，标签由 border/update_outside 刷新
execute as @a[team=pillar,gamemode=survival,tag=pillar.border.outside] run damage @s 2 minecraft:outside_border
