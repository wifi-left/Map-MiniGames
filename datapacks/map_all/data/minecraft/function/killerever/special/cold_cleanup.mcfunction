##
## 雪山村庄：游戏结束清理寒冷机制
##
kill @e[tag=killer.cold.heater]
scoreboard players set @a[team=play.killer] killer.cold 0
scoreboard players set @a[team=play.killer] killer.cold.cd 0
tag @a remove killer.cold.near
tag @a remove killer.cold.warm
