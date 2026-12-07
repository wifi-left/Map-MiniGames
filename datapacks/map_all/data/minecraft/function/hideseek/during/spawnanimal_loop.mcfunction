##
## 假方块：循环补齐（每次生成一个，直到本轮额度用完）
##
function hideseek/during/spawnanimal
scoreboard players remove hide.anicount.need board 1
execute if score hide.anicount.need board matches 1.. run function hideseek/during/spawnanimal_loop
