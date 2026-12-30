##
## 工坊大师：发送“普通”版本榜单行（含是否连线分支，非宏无参数）
##
execute if score workshop.bingo.linked board matches 1 run return run function workshop/rank/tell_nl
function workshop/rank/tell_nu
