##
## 工坊大师：检测执行者主手物品是否匹配谓词（宏参数 pred；不消耗物品）
## 匹配成功置 workshop.bingo.predhit board = 1（调用方需先清零）
##
$execute if items entity @s weapon.mainhand $(pred) run scoreboard players set workshop.bingo.predhit board 1
