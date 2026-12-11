##
## 躲猫猫：bossbar（准备阶段显示猎人出动倒计时；追逐阶段显示剩余时间 / 节点 / 存活 / 倒地）
## 全部节点点亮后，追加全亮坚守 / 等待最后 60 秒的倒计时（双方都可见）
##
# 准备阶段：猎人出动倒计时（进度条随 hide.huntgo 递减）
execute if score hide.state state matches 2 run bossbar set minecraft:hideseek name ["\u00a7c猎人将在 ",{"score":{"objective":"board","name":"hide.huntgo"},"color":"gold"},"\u00a7c 秒后出动"]
execute if score hide.state state matches 2 run execute store result bossbar minecraft:hideseek max run scoreboard players get hide.prepare board
execute if score hide.state state matches 2 run execute store result bossbar minecraft:hideseek value run scoreboard players get hide.huntgo board
# 追逐阶段：剩余时间 / 节点 / 存活 / 倒地（未全亮）
execute if score hide.state state matches 1 if score hide.litcnt board < hide.enabledcnt board run bossbar set minecraft:hideseek name ["\u00a7b剩余：",{"score":{"objective":"board","name":"hide.resttime"},"color":"gold"},"\u00a76s  \u00a7e节点：",{"score":{"objective":"board","name":"hide.litcnt"},"color":"yellow"},"/",{"score":{"objective":"board","name":"hide.enabledcnt"},"color":"yellow"},"  \u00a7a存活：",{"score":{"objective":"board","name":"hide.restanimals"},"color":"green"},"  \u00a7c倒地：",{"score":{"objective":"board","name":"hide.downcnt"},"color":"red"}]
# 追逐阶段：全亮后追加坚守倒计时（尚未守满 30 秒，且剩余时间足够）
execute if score hide.state state matches 1 if score hide.litcnt board >= hide.enabledcnt board if score hide.lithold board matches 1.. if score hide.lithold board <= hide.resttime board run bossbar set minecraft:hideseek name ["\u00a7b剩余：",{"score":{"objective":"board","name":"hide.resttime"},"color":"gold"},"\u00a76s  \u00a7e节点：",{"score":{"objective":"board","name":"hide.litcnt"},"color":"yellow"},"/",{"score":{"objective":"board","name":"hide.enabledcnt"},"color":"yellow"},"  \u00a7a存活：",{"score":{"objective":"board","name":"hide.restanimals"},"color":"green"},"  \u00a76全亮坚守：",{"score":{"objective":"board","name":"hide.lithold"},"color":"yellow"},"\u00a76s"]
# 追逐阶段：剩余时间不足以守满 30 秒 → 显示保持全亮到结束所需秒数
execute if score hide.state state matches 1 if score hide.litcnt board >= hide.enabledcnt board if score hide.lithold board matches 1.. if score hide.lithold board > hide.resttime board run bossbar set minecraft:hideseek name ["\u00a7b剩余：",{"score":{"objective":"board","name":"hide.resttime"},"color":"gold"},"\u00a76s  \u00a7e节点：",{"score":{"objective":"board","name":"hide.litcnt"},"color":"yellow"},"/",{"score":{"objective":"board","name":"hide.enabledcnt"},"color":"yellow"},"  \u00a7a存活：",{"score":{"objective":"board","name":"hide.restanimals"},"color":"green"},"  \u00a7e保持全亮：",{"score":{"objective":"board","name":"hide.resttime"},"color":"yellow"},"\u00a7es"]
# 追逐阶段：守满后等待最后 60 秒
execute if score hide.state state matches 1 if score hide.litcnt board >= hide.enabledcnt board if score hide.lithold board matches ..0 if score hide.resttime board matches 61.. run bossbar set minecraft:hideseek name ["\u00a7b剩余：",{"score":{"objective":"board","name":"hide.resttime"},"color":"gold"},"\u00a76s  \u00a7e节点：",{"score":{"objective":"board","name":"hide.litcnt"},"color":"yellow"},"/",{"score":{"objective":"board","name":"hide.enabledcnt"},"color":"yellow"},"  \u00a7a存活：",{"score":{"objective":"board","name":"hide.restanimals"},"color":"green"},"  \u00a7a再坚持：",{"score":{"objective":"board","name":"hide.holdleft"},"color":"yellow"},"\u00a7as"]
execute if score hide.state state matches 1 run execute store result bossbar minecraft:hideseek max run scoreboard players get hide.maxtime board
execute if score hide.state state matches 1 run execute store result bossbar minecraft:hideseek value run scoreboard players get hide.resttime board
bossbar set minecraft:hideseek players
tag @a[team=hide.wait] add hide.player
tag @a[team=hide.play.ani] add hide.player
tag @a[team=hide.play.hun] add hide.player
bossbar set minecraft:hideseek players @a[tag=hide.player]
tag @a remove hide.player
