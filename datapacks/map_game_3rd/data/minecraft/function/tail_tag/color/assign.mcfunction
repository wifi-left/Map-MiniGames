##
## 抢尾巴：按顺序给玩家分配 1..16 循环颜色（执行者为玩家），颜色存于 state 计分项
##
scoreboard players operation @s state = tail_tag.next_color board
scoreboard players add tail_tag.next_color board 1
execute if score tail_tag.next_color board matches 17 run scoreboard players set tail_tag.next_color board 1
