##
## 方块问答王：向每位在线参与者输出自己的名次与总分（执行者为玩家）
##
tellraw @s ["§6你的名次：§e第 ",{"score":{"name":"@s","objective":"quizzer.rank"},"color":"yellow"}," §6名 | 总分：§6",{"score":{"name":"@s","objective":"quizzer.total"},"color":"gold"}]
