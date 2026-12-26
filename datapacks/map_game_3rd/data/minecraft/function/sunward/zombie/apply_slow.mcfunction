##
## 阳光守卫战：寒冰减速（冻结 40% 持续 2 秒 = 40 tick；执行者 = 僵尸 @s）
## 同一减速期内重复命中只刷新持续时间，不重复乘算
##
execute unless score @s sunward.zslow matches 1.. run scoreboard players operation @s sunward.zspd *= sunward.c.3 board
execute unless score @s sunward.zslow matches 1.. run scoreboard players operation @s sunward.zspd /= sunward.c.5 board
scoreboard players set @s sunward.zslow 40
