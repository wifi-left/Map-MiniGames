##
## 采蜜大作战：比较其他参与者是否严格优于当前参与者（执行者为其他参与者）
##
execute if score @s finder.score > finder.score.cur board run scoreboard players add finder.rank.better board 1
