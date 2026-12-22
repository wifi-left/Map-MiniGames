##
## 掉落：比较其他参与者是否严格优于当前参与者（执行者为其他参与者）
##
execute if score @s platform_drop.score > platform_drop.score.cur board run scoreboard players add platform_drop.rank.better board 1
