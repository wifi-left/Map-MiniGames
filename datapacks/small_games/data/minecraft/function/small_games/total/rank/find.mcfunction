##
## 以 @s 身份执行：分数等于当前最高分则标记（同分并列）
## 本函数是宏函数：obj 为参与排名的计分项（score 或 merchant.coin）
##

$execute if score @s $(obj) = total.rank.max board run tag @s add total.rank.found
