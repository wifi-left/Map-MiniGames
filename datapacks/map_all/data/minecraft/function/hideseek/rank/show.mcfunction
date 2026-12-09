##
## 躲猫猫：定期贡献排行榜（只显示前 3 名及其贡献值，不使用 sidebar）
## 视角标签 hide.rank.viewer 覆盖双方参与者；同时给每人显示自己的贡献值。
##
tag @a[team=hide.play.ani] add hide.rank.cand
tag @a[team=hide.play.ani] add hide.rank.team.ani
tag @a[team=hide.play.ani] add hide.rank.viewer
tag @a[team=hide.play.hun] add hide.rank.cand
tag @a[team=hide.play.hun] add hide.rank.team.hun
tag @a[team=hide.play.hun] add hide.rank.viewer

scoreboard players set hide.rank.max board 0
execute as @a[tag=hide.rank.cand] run function hideseek/rank/max
execute if score hide.rank.max board matches 1.. run tellraw @a[tag=hide.rank.viewer] [{"text":"\n[躲猫猫] 贡献排行榜","color":"gold","bold":true}]
execute if score hide.rank.max board matches 1.. run function hideseek/rank/one {label:"第 1 名",color:"gold"}
execute if score hide.rank.max board matches 1.. run function hideseek/rank/one {label:"第 2 名",color:"yellow"}
execute if score hide.rank.max board matches 1.. run function hideseek/rank/one {label:"第 3 名",color:"light_purple"}

# 兜底：确保所有参与者都回到原队伍（防止离队后未成功加回）
execute as @a[tag=hide.rank.team.ani] run team join hide.play.ani @s
execute as @a[tag=hide.rank.team.hun] run team join hide.play.hun @s

execute as @a[tag=hide.rank.viewer] run tellraw @s [{"text":"[躲猫猫] 你的贡献值：","color":"gray"},{"score":{"name":"@s","objective":"hide.cp"},"color":"gold"}]

tag @a remove hide.rank.cand
tag @a remove hide.rank.top
tag @a remove hide.rank.viewer
tag @a remove hide.rank.team.ani
tag @a remove hide.rank.team.hun
