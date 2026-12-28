##
## 赛车：等待 parkourworld 全区域（临时 forceload 清理用）与关键点区块加载完成后执行 reset
## 若区块尚未加载则每秒重试
##
execute in parkourworld if loaded 642 -58 -108 if loaded 514 -58 -236 if loaded 769 -58 -236 if loaded 514 -58 19 if loaded 769 -58 19 if loaded 684 -58 -89 if loaded 563 -58 -143 if loaded 599 -58 -61 if loaded 631 -58 -177 if loaded 609 -58 -111 if loaded 624 -58 -59 if loaded 652 -58 -30 run return run function minecraft:car_race/reset
schedule function minecraft:car_race/try_reset 1s replace
