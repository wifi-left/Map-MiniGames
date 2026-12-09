##
## 躲猫猫：排行榜 —— 取当前候选中的最高 CP
## 打印前让上榜玩家临时离队（避免队伍 prefix 让名字太长），打完按记录加回原队。
##
scoreboard players set hide.rank.max board 0
execute as @a[tag=hide.rank.cand] run function hideseek/rank/max
execute if score hide.rank.max board matches ..0 run return 0
tag @a remove hide.rank.top
execute as @a[tag=hide.rank.cand] run function hideseek/rank/tag
execute as @a[tag=hide.rank.top] run team leave @s
$tellraw @a[tag=hide.rank.viewer] [{"text":"\n$(label) ","color":"$(color)","bold":true},{"selector":"@a[tag=hide.rank.top]"},{"text":"  贡献 ","color":"gray"},{"score":{"name":"hide.rank.max","objective":"board"},"color":"yellow"}]
execute as @a[tag=hide.rank.top,tag=hide.rank.team.ani] run team join hide.play.ani @s
execute as @a[tag=hide.rank.top,tag=hide.rank.team.hun] run team join hide.play.hun @s
tag @a[tag=hide.rank.top] remove hide.rank.cand
