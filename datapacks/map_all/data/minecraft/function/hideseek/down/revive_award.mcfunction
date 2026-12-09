##
## 躲猫猫：救起队友的奖励（以救援者为 @s 执行）
##
function hideseek/cp/add {n:2}
tellraw @s [{"text":"[躲猫猫] 成功救援队友，贡献 +2",color:"green"}]
