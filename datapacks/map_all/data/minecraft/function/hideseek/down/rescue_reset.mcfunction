##
## 躲猫猫：救援被打断（以倒地者为 @s 执行）
## 附近没有可救援的队友（离开范围 / 飞行中）时清零进度。
##
execute if score @s hide.rescue matches 1.. run title @s actionbar [{"text":"救援中断","color":"red"}]
scoreboard players set @s hide.rescue 0
