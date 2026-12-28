##
## 阳光守卫战：寒冰减速（冻结 40% 持续 2 秒 = 40 tick；执行者 = 僵尸 @s）
## 同一减速期内重复命中只刷新持续时间，不重复乘算
##
execute store result score #sunward.d.zslow temp run data get entity @s data.sunward.zslow
execute store result score #sunward.d.zspd temp run data get entity @s data.sunward.zspd
execute unless score #sunward.d.zslow temp matches 1.. run scoreboard players operation #sunward.d.zspd temp *= sunward.c.3 board
execute unless score #sunward.d.zslow temp matches 1.. run scoreboard players operation #sunward.d.zspd temp /= sunward.c.5 board
execute unless score #sunward.d.zslow temp matches 1.. run execute store result entity @s data.sunward.zspd int 1 run scoreboard players get #sunward.d.zspd temp
data modify entity @s data.sunward.zslow set value 40
