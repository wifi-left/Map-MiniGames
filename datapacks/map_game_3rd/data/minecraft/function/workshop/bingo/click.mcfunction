##
## 工坊大师：Bingo 模式下右键交付台（执行者为点击的上场玩家）
## 25 格任意顺序交付；多格同时匹配时优先难度 tier 高（3>2>1）的格子，同级按格号 1..25 顺序
##
execute if score @s workshop.done matches 25.. run scoreboard players set @s workshop.cd 5
execute if score @s workshop.done matches 25.. run tellraw @s ["§e你们队已点亮全部 25 格！请保留成绩，等待本波结束。"]
execute if score @s workshop.done matches 25.. run playsound entity.villager.yes player @s ~ ~ ~ 1 1 1
execute if score @s workshop.done matches 25.. run return 0

scoreboard players operation workshop.bingo.gidx board = @s workshop.idx
scoreboard players set workshop.bingo.found board 0
scoreboard players set workshop.bingo.matched_done board 0
scoreboard players set workshop.bingo.tier board 3
function workshop/bingo/scan_tier

execute if score workshop.bingo.found board matches 1 run return run function workshop/bingo/complete_found

scoreboard players set @s workshop.cd 5
playsound entity.villager.no player @s ~ ~ ~ 1 0.8 1
execute if score workshop.bingo.matched_done board matches 1 run return run tellraw @s ["§e该目标对应的格子已经被你们队点亮过了！剩余未完成目标请右键展示台查看。"]
tellraw @s ["§c这不是 Bingo 表（未完成格）所需的目标物品！右键展示台可查看 5×5 Bingo 表。"]
