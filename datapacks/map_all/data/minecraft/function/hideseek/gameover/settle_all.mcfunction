##
## 躲猫猫：按阵营 + 阵营内贡献排名结算（服务端执行）
## 获胜阵营全员基础 2 分；双方阵营内贡献前三再 +2/+1/+1（并列名次一起获得）
##
tag @a remove hide.cp.cand
scoreboard players set @a[tag=play.total] hide.award 0
execute if score hide.winner board matches 1 run scoreboard players set @a[team=hide.play.ani,tag=play.total] hide.award 2
execute if score hide.winner board matches 2 run scoreboard players set @a[team=hide.play.hun,tag=play.total] hide.award 2
function hideseek/cp/rank_team {team:"hide.play.ani"}
function hideseek/cp/rank_team {team:"hide.play.hun"}
execute as @a[tag=play.total] run function hideseek/cp/settle
