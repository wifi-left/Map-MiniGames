##
## 躲猫猫：游戏进行中加入 → 以猎人身份参与（避免出现观战位）
##
tellraw @s [{"text":"[躲猫猫] 本局已开始，你以猎人身份加入。","color":"gold"}]
team join hide.play.hun @s
gamemode adventure @s
effect clear @s
clear @s
function hideseek/reset_player
function hideseek/during/hunitem
function hideseek/config/hun_spawn
