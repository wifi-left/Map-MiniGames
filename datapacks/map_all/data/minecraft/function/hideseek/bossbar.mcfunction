##
## 躲猫猫：bossbar（剩余时间 / 节点 / 存活 / 倒地）
##
bossbar set minecraft:hideseek name ["\u00a7b剩余：",{"score":{"objective":"board","name":"hide.resttime"},"color":"gold"},"\u00a76s  \u00a7e节点：",{"score":{"objective":"board","name":"hide.litcnt"},"color":"yellow"},"/",{"score":{"objective":"board","name":"hide.enabledcnt"},"color":"yellow"},"  \u00a7a存活：",{"score":{"objective":"board","name":"hide.restanimals"},"color":"green"},"  \u00a7c倒地：",{"score":{"objective":"board","name":"hide.downcnt"},"color":"red"}]
execute store result bossbar minecraft:hideseek max run scoreboard players get hide.maxtime board
execute store result bossbar minecraft:hideseek value run scoreboard players get hide.resttime board
bossbar set minecraft:hideseek players
tag @a[team=hide.wait] add hide.player
tag @a[team=hide.play.ani] add hide.player
tag @a[team=hide.play.hun] add hide.player
bossbar set minecraft:hideseek players @a[tag=hide.player]
tag @a remove hide.player
