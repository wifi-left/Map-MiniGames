##
## 阳光守卫战：准备倒计时结束 → 进入战斗阶段（单位解冻）
##
execute unless score sunward.state state matches 2 run return 0
scoreboard players set sunward.state state 3
scoreboard players operation sunward.time board = sunward.limit board
title @a[team=sunward] title {text:"战斗开始！",color:"red",bold:true}
title @a[team=sunward] subtitle {text:"装置/僵尸已解冻，全力攻防！",color:"yellow"}
execute as @a[tag=sunward.play] at @s run playsound entity.ender_dragon.growl player @s ~ ~ ~ 0.6 1 1
