##
## 躲猫猫：结算总结（在 over 里、转旁观之后调用）
## 展示节点进度、存活/倒地、双方贡献值，以及本局被转化的玩家。
##
tellraw @a ["\n",{"text":"方块躲猫猫 ＞ 游戏结束！","color":"aqua","bold":true},"\n"]
tellraw @a [{"text":"节点：","color":"yellow"},{"score":{"name":"hide.litcnt","objective":"board"},"color":"white"},{"text":" / ","color":"dark_gray"},{"score":{"name":"hide.enabledcnt","objective":"board"},"color":"white"},{"text":"    存活：","color":"green"},{"score":{"name":"hide.restanimals","objective":"board"},"color":"white"},{"text":"    倒地：","color":"red"},{"score":{"name":"hide.downcnt","objective":"board"},"color":"white"}]
tellraw @a [{"text":"\n躲藏者：","color":"green","bold":true}]
execute as @a[team=hide.play.ani] run tellraw @a [{"text":"  "},{"selector":"@s"},{"text":"  贡献 ","color":"yellow"},{"score":{"name":"@s","objective":"hide.cp"},"color":"gold"}]
tellraw @a [{"text":"\n猎人：","color":"red","bold":true}]
execute as @a[team=hide.play.hun] run tellraw @a [{"text":"  "},{"selector":"@s"},{"text":"  贡献 ","color":"yellow"},{"score":{"name":"@s","objective":"hide.cp"},"color":"gold"}]
execute if entity @a[tag=hide.converted] run tellraw @a [{"text":"\n本局被转化：","color":"gray"},{"selector":"@a[tag=hide.converted]"}]
