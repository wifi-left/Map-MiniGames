##
## 密室杀手：收回一把在外的飞刀（以飞刀箭 / 掉落物为 @s）
## 先在飞刀当前位置生成一道雷，再移除飞刀并计数
##
execute at @s run summon lightning_bolt ~ ~ ~
scoreboard players add killer.tmp.recall temp 1
kill @s
