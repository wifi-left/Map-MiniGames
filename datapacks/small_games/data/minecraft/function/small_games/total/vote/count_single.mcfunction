## 统计 single 范围当前在线人数与支持票数
scoreboard players set total.skip.support board 0
scoreboard players set total.skip.total board 0
scoreboard players set total.skip.oppose board 0
execute as @a[tag=play.total,tag=!GLOBAL.SPEC,tag=total.skip.support] run scoreboard players add total.skip.support board 1
execute as @a[tag=play.total,tag=!GLOBAL.SPEC] run scoreboard players add total.skip.total board 1
