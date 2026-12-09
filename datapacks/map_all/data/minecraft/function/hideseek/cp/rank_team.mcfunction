##
## 躲猫猫：单个阵营内按贡献值档位加分（$(team) 为阵营）
## 取贡献值最高的三档分数：第一档对应的人 +2，第二、三档对应的人各 +1。
## 同档分数的人全部一起获得（并列则人数更多），只统计贡献 > 0 的玩家。
##
$tag @a[team=$(team),tag=play.total,scores={hide.cp=1..}] add hide.cp.cand
# 第一档分数
scoreboard players set hide.cp.cut board 0
$execute as @a[team=$(team),tag=hide.cp.cand] run function hideseek/cp/max_cand
$execute as @a[team=$(team),tag=hide.cp.cand] if score @s hide.cp = hide.cp.cut board run function hideseek/cp/take {n:2}
# 第二档分数
scoreboard players set hide.cp.cut board 0
$execute as @a[team=$(team),tag=hide.cp.cand] run function hideseek/cp/max_cand
$execute as @a[team=$(team),tag=hide.cp.cand] if score @s hide.cp = hide.cp.cut board run function hideseek/cp/take {n:1}
# 第三档分数
scoreboard players set hide.cp.cut board 0
$execute as @a[team=$(team),tag=hide.cp.cand] run function hideseek/cp/max_cand
$execute as @a[team=$(team),tag=hide.cp.cand] if score @s hide.cp = hide.cp.cut board run function hideseek/cp/take {n:1}
tag @a remove hide.cp.cand
