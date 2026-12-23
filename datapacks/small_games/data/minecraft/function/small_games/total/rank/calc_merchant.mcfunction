##
## 商贾模式（桌游模式）最终排名：对全部 play.total 玩家按 merchant.coin 排名
## 同金币并列同名次，金币最低为 0（无记录补 0）
##

execute as @a[tag=play.total] run tag @s add total.rank.pool
scoreboard players add @a[tag=play.total] merchant.coin 0

function small_games/total/rank/next {i:1,obj:"merchant.coin"}
function small_games/total/rank/next {i:2,obj:"merchant.coin"}
function small_games/total/rank/next {i:3,obj:"merchant.coin"}
function small_games/total/rank/next {i:4,obj:"merchant.coin"}
function small_games/total/rank/next {i:5,obj:"merchant.coin"}

tag @a remove total.rank.pool
tag @a remove total.rank.found
