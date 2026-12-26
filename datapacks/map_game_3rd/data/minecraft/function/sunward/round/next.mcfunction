##
## 阳光守卫战：第 1 轮结束 → 进入第 2 轮（攻防互换）
##
scoreboard players set sunward.round board 2
title @a[team=sunward] title {text:"攻防互换！",color:"yellow",bold:true}
title @a[team=sunward] subtitle {text:"第 2 轮准备阶段（15 秒）",color:"gray"}
function minecraft:sunward/round/begin
