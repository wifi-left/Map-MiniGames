# 金币最低为0（小于0则设置为0，不设置负数）
execute if score @s merchant.coin matches ..-1 run scoreboard players set @s merchant.coin 0
