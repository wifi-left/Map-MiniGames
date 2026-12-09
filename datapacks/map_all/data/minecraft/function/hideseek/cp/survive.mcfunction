##
## 躲猫猫：每 20 秒存活 +1 CP（上限 6，倒地期间不累计）
## 以玩家为 @s 执行
##
scoreboard players set @s hide.survtime 0
execute if score @s hide.surv matches ..5 run scoreboard players add @s hide.cp 1
execute if score @s hide.surv matches ..5 run scoreboard players add @s hide.surv 1
