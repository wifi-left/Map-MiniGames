## 统计 b 范围当前在线人数与支持票数
scoreboard players set total.skip.b.support board 0
scoreboard players set total.skip.b.total board 0
scoreboard players set total.skip.b.oppose board 0
execute as @a[tag=play.total,tag=total.sel.b,tag=!GLOBAL.SPEC,tag=total.skip.support] run scoreboard players add total.skip.b.support board 1
execute as @a[tag=play.total,tag=total.sel.b,tag=!GLOBAL.SPEC] run scoreboard players add total.skip.b.total board 1
