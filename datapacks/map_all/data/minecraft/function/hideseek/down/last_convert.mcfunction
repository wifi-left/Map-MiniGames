##
## 躲猫猫：只剩 1 名躲藏者时，被击倒直接转化为猎人
## 以被击倒的躲藏者为 @s 执行
##
scoreboard players set @s hide.down 0
scoreboard players set @s hide.rescue 0
scoreboard players set @s hide.taunt 0
scoreboard players set @s hide.tauntwin 0
scoreboard players set @s hide.breath 0
scoreboard players set @s hide.once 1
function hideseek/lib/kill_disguise
ride @s dismount
function hideseek/down/convert
