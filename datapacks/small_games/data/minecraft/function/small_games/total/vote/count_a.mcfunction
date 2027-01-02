## 统计 a 范围当前在线人数与支持票数
scoreboard players set total.skip.a.support board 0
scoreboard players set total.skip.a.total board 0
scoreboard players set total.skip.a.oppose board 0
execute as @a[tag=play.total,tag=total.sel.a,tag=!GLOBAL.SPEC,tag=total.skip.support] run scoreboard players add total.skip.a.support board 1
execute as @a[tag=play.total,tag=total.sel.a,tag=!GLOBAL.SPEC] run scoreboard players add total.skip.a.total board 1
