##
## 雪山村庄：寒冷值上下限
##
execute if score @s killer.cold matches 101.. run scoreboard players set @s killer.cold 100
execute if score @s killer.cold matches ..0 run scoreboard players set @s killer.cold 0
